import GeoTransfer

/-! Five 13-bit lanes for the actual graph, including all enabled special positions.
Reuse the existing chart, direction and frame conventions. Only the finite permutation
wiring and the domain of decoded masks grow. No row or edge table occurs in these proofs. -/
open EdenUpper
namespace EdenFive

open EdenBits (label direction dirCode dirCode_dir address arrival arrival_address
  reflected rotated faced oriented oriented_div oriented_row exchange mask_subset)

abbrev slot := EdenBits.slot
abbrev frame := EdenBits.frame
abbrev present := EdenBits.present
abbrev leader := EdenBits.leader

/-- All 65 ordinary or active tagged positions in the local frame. -/
def sites (s : ℕ) : Finset Label :=
  ((Finset.range 65).filter fun i ↦ s.testBit i).image label

def flat (s : ℕ) : Bool := ((s &&& 4504149450301441) == s)

/-- Mirror all five lanes simultaneously. In each lane keep bit 0 and reverse bits
1 to 12, by reversing each nibble then interchanging the outer two nibbles. -/
def reflect5 (x : ℕ) : ℕ :=
  let a := exchange x 1 12296327999322933930
  let b := exchange a 2 7377796799593760358
  exchange b 8 135124483509043230 ||| (b &&& 2161991736144691680) ||| (x &&& 4504149450301441)

/-- In each 13-bit lane the lowest k positions receive the wraparound part. -/
def rotate5 (x k : ℕ) : ℕ :=
  let low := ((1 <<< k) - 1) * 4504149450301441
  let high := 36893488147419103231 - low
  ((x <<< k) &&& high) ||| ((x >>> (13-k)) &&& low)

def aligned (t v : ℕ) : ℕ :=
  rotate5 (if 13 ≤ v then reflect5 t else t) (v%13)

/-- An extra leading lane allows a newly reached site one column ahead.
On advancement, the oldest lane of the predecessor cannot match a needed bit. -/
def transfer (s t d a v : ℕ) : Bool :=
  let needed := aligned t v <<< 13
  let haveMask := (((s % 36893488147419103232) <<< 13) ||| (1 <<< arrival a)) <<< (13*d)
  ((needed &&& haveMask) == needed)

lemma mem_sites (s : ℕ) (b : Label) :
    b ∈ sites s ↔ ∃ i < 65, s.testBit i = true ∧ label i = b := by
  simp only [sites,Finset.mem_image,Finset.mem_filter,Finset.mem_range]
  exact ⟨fun ⟨i,⟨hi,hb⟩,he⟩ ↦ ⟨i,hi,hb,he⟩,fun ⟨i,hi,hb,he⟩ ↦ ⟨i,⟨hi,hb⟩,he⟩⟩

lemma source_ok (s a : ℕ) (ha : a < 260) (h : present s a = true) :
    (slot a).site ∈ sites s := by
  refine (mem_sites _ _).mpr ⟨a/4,by omega,?_,rfl⟩
  rw [Nat.testBit_eq_decide_div_mod_eq]
  simpa only [present,EdenBits.present,Nat.shiftRight_eq_div_pow,beq_iff_eq,decide_eq_true_eq] using h

lemma leader_ok (s : ℕ) (h : leader s = true) : ∃ b ∈ sites s, b.1 = 0 := by
  obtain ⟨b,hb,hl⟩ := EdenBits.leader_ok s h
  obtain ⟨i,hi,on,rfl⟩ := (EdenBits.mem_sites _ _).mp hb
  exact ⟨_,(mem_sites _ _).mpr ⟨i,by omega,on,rfl⟩,hl⟩

lemma flat_ok (s : ℕ) (h : flat s = true) : ∀ b ∈ sites s, b.2 = 0 := by
  intro b hb
  obtain ⟨i,_,hi,rfl⟩ := (mem_sites s b).mp hb
  have eq : (s &&& 4504149450301441) = s := by simpa [flat] using h
  have e := congrArg (fun n : ℕ ↦ n.testBit i) eq
  have shape : (4504149450301441:ℕ) = (2^0 ||| 2^13 ||| 2^26 ||| 2^39 ||| 2^52) := by decide
  simp only [shape,Nat.testBit_and,hi,Bool.true_and,Nat.testBit_or,Nat.testBit_two_pow,
    Bool.or_eq_true,decide_eq_true_eq] at e
  have hi' : i % 13 = 0 := by omega
  simp [label,hi']

lemma slot_inj {a b : ℕ} (ha : a < 260) (hb : b < 260) (h : slot a = slot b) : a = b := by
  have x := congrArg (fun z : Slot ↦ z.site.1.val) h
  have y := congrArg (fun z : Slot ↦ z.site.2.val) h
  have d := congrArg (fun z : Slot ↦ dirCode z.dir) h
  simp only [slot,EdenBits.slot,label,ZMod.val_natCast,Nat.mod_mod,dirCode_dir] at x y d
  omega

lemma frame_inj {v w : ℕ} (hv : v < 26) (hw : w < 26) (h : frame v = frame w) : v = w := by
  have x := congrArg (fun z : Frame ↦ z.shift.val) h
  have y := congrArg Frame.flip h
  simp only [frame,EdenBits.frame,ZMod.val_natCast,Nat.mod_mod,decide_eq_decide] at x y
  omega

private abbrev carries (k mask i j : ℕ) :=
  (j = k+i ∧ mask.testBit i = true) ∨ (i = k+j ∧ mask.testBit j = true)

private def swapAt (k mask i : ℕ) := if mask.testBit i then i+k else i-k

private lemma exchange_ok {x k mask i j : ℕ} (h : x.testBit i = true)
    (cert : carries k mask i j) : (exchange x k mask).testBit j = true := by
  rw [exchange,Nat.testBit_or,Nat.testBit_shiftLeft,Nat.testBit_and,
    Nat.testBit_and,Nat.testBit_shiftRight,Bool.or_eq_true]
  rcases cert with ⟨rfl,b⟩|⟨rfl,b⟩
  · left
    simp [b,h]
  · right
    simp [b,h]

private lemma reflect_routes :
    ∀ e : Fin 65,
      let i := e.val
      let j := reflected i
      let a := swapAt 1 12296327999322933930 i
      let b := swapAt 2 7377796799593760358 a
      (j = i ∧ (4504149450301441:ℕ).testBit j = true) ∨
      (carries 1 12296327999322933930 i a ∧ carries 2 7377796799593760358 a b ∧
        (carries 8 135124483509043230 b j ∨ (j = b ∧ (2161991736144691680:ℕ).testBit j = true))) := by
  decide +kernel

lemma reflect5_ok (x i : ℕ) (hi : i < 65) (on : x.testBit i = true) :
    (reflect5 x).testBit (reflected i) = true := by
  have cert := reflect_routes ⟨i,hi⟩
  dsimp only at cert
  rw [reflect5,Nat.testBit_or,Bool.or_eq_true]
  rcases cert with ⟨e,b⟩|⟨p,q,last⟩
  · right
    rw [Nat.testBit_and,b,e,on]
    rfl
  · left
    have h := exchange_ok (exchange_ok on p) q
    rw [Nat.testBit_or,Bool.or_eq_true]
    rcases last with last|⟨e,b⟩
    · exact .inl (exchange_ok h last)
    · right
      rw [Nat.testBit_and,b,e,h]
      rfl

private lemma rotate_routes :
    ∀ e : Fin 65, ∀ b : Fin 13,
      let i := e.val
      let k := b.val
      let j := rotated i k
      let lo := ((1 <<< k) - 1) * 4504149450301441
      (j = k+i ∧ (36893488147419103231-lo).testBit j = true) ∨
      (i = (13-k)+j ∧ lo.testBit j = true) := by
  decide +kernel

lemma rotate5_ok (x i k : ℕ) (hi : i < 65) (hk : k < 13) (on : x.testBit i = true) :
    (rotate5 x k).testBit (rotated i k) = true := by
  have cert := rotate_routes ⟨i,hi⟩ ⟨k,hk⟩
  dsimp only at cert
  rw [rotate5,Nat.testBit_or,Bool.or_eq_true]
  rcases cert with ⟨e,b⟩|⟨e,b⟩
  · left
    rw [Nat.testBit_and,b,Nat.testBit_shiftLeft,e]
    simp [on]
  · right
    rw [Nat.testBit_and,b,Nat.testBit_shiftRight,← e,on]
    rfl

lemma faced_lt (i v : ℕ) (hi : i < 65) : faced i v < 65 := by
  unfold faced reflected
  split <;> omega

lemma aligned_ok (t i v : ℕ) (hi : i < 65) (on : t.testBit i = true) :
    (aligned t v).testBit (oriented i v) = true := by
  refine rotate5_ok _ _ _ (faced_lt i v hi) (Nat.mod_lt _ (by decide)) ?_
  unfold faced
  split
  · exact reflect5_ok t i hi on
  · exact on

lemma old_address (i : ℕ) (hi : i < 65) : address (13+i) = addr (label i) := by
  refine Prod.ext ?_ ?_
  · simp only [address,addr,label]
    omega
  · simp only [address,addr,label]
    congr 1
    omega

lemma oriented_address (i v d : ℕ) (hi : i < 65) (hd : 13*d ≤ 13+oriented i v) :
    address (13+oriented i v-13*d) = rebase d (frame v) (label i) := by
  refine Prod.ext ?_ ?_
  · simp only [address,rebase,addr,label]
    have := oriented_div i v
    omega
  · have eq : (13+oriented i v-13*d)%13 = oriented i v % 13 := by omega
    simp only [address,rebase,eq,oriented_row]

lemma previous_or_new (s a j : ℕ)
    (h : (((s % 36893488147419103232) <<< 13) ||| (1 <<< arrival a)).testBit j = true) :
    address j = (slot a).target ∨ ∃ c ∈ sites s, address j = addr c := by
  rw [Nat.testBit_or,Bool.or_eq_true] at h
  rcases h with old | new
  · rw [Nat.testBit_shiftLeft,show 36893488147419103232 = (2:ℕ)^65 by decide,
      Nat.testBit_mod_two_pow,Bool.and_eq_true,Bool.and_eq_true,decide_eq_true_eq,
      decide_eq_true_eq] at old
    refine .inr ⟨label (j-13),(mem_sites _ _).mpr ⟨j-13,old.2.1,old.2.2,rfl⟩,?_⟩
    have e := old_address (j-13) old.2.1
    rwa [show 13+(j-13) = j by omega] at e
  · rw [show (1:ℕ) <<< arrival a = 2^(arrival a) by simp [Nat.shiftLeft_eq],
      Nat.testBit_two_pow,decide_eq_true_eq] at new
    exact .inl (new ▸ arrival_address a)

theorem transfer_ok (s t d a v : ℕ) (h : transfer s t d a v = true) :
    ∀ b ∈ sites t, rebase (d:ℤ) (frame v) b = (slot a).target ∨
      ∃ c ∈ sites s, rebase (d:ℤ) (frame v) b = addr c := by
  intro b hb
  obtain ⟨i,hi,on,rfl⟩ := (mem_sites t b).mp hb
  have bit : (aligned t v <<< 13).testBit (13+oriented i v) = true := by
    rw [Nat.testBit_shiftLeft]
    simp [aligned_ok t i v hi on]
  unfold transfer at h
  have hm := mask_subset (beq_iff_eq.mp h) _ bit
  rw [Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq] at hm
  rw [← oriented_address i v d hi hm.1]
  exact previous_or_new s a _ hm.2

end EdenFive
