import GeoSupply

/-! The SIMD counts are the number of distinct base predecessors and one
additional clock for each enabled tag touching the target. -/
namespace WideGeo
set_option exponentiation.threshold 1024
set_option maxHeartbeats 1500000
variable {n x y a b c d i j k g : Nat}

def arm (v : Nat) : Nat → Nat
  | 0 => extract v 0 65
  | 1 => extract v 26 52
  | 2 => rotate (extract v 13 65) 12
  | _ => rotate (extract v 13 65) 1

def arms (v : Nat) := arm v 0 ||| arm v 1 ||| arm v 2 ||| arm v 3

def useBase (s v d : Nat) := flag (arm v d &&& base s)
def useTag (s v j : Nat) := flag (tag s j &&& arms v)

def r0 (s v : Nat) := useBase s v 0 + useBase s v 1 + useBase s v 2 + useBase s v 3

def extraBits (s v : Nat) := useTag s v 0 + 2*useTag s v 1 + 4*useTag s v 2

def DisjointTags (s : Nat) : Prop :=
  ((base s &&& (tag s 0 ||| tag s 1 ||| tag s 2)) |||
    (tag s 0 &&& (tag s 1 ||| tag s 2)) ||| (tag s 1 &&& tag s 2)) = 0

theorem extract_target (g : Nat) (hab : a+b ≤ 78) :
    extract (target g) a b = extract g a b := by
  apply Nat.eq_of_testBit_eq
  intro r
  simp only [target,extract,Nat.shiftRight_zero,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight]
  by_cases hr : r < b
  · simp [hr,show a+r < 78 by omega]
  · simp [hr]

theorem item_east (g : Nat) (hi : i<n) :
    item (east n g) i = arm (target (item g i)) 0 := by
  rw [east,item_fields _ (by decide : 0+65 ≤ 640) hi,arm,extract_target _ (by decide)]

theorem item_west (g : Nat) (hi : i<n) :
    item (west n g) i = arm (target (item g i)) 1 := by
  rw [west,item_fields _ (by decide : 26+52 ≤ 640) hi,arm,extract_target _ (by decide)]

private theorem vert_lt (g : Nat) (hi : i<n) : item (fields n g 13 65) i < 2^80 := by
  rw [item_fields _ (by decide : 13+65 ≤ 640) hi]
  exact (extract_lt ..).trans (by decide)

theorem item_north (g : Nat) (hi : i<n) :
    item (north n g) i = arm (target (item g i)) 2 := by
  rw [north,item_roll (fun _ hl ↦ vert_lt _ hl) (by decide : 12 < 13) hi,
    item_fields _ (by decide : 13+65 ≤ 640) hi,arm,extract_target _ (by decide)]

theorem item_south (g : Nat) (hi : i<n) :
    item (south n g) i = arm (target (item g i)) 3 := by
  rw [south,item_roll (fun _ hl ↦ vert_lt _ hl) (by decide : 1 < 13) hi,
    item_fields _ (by decide : 13+65 ≤ 640) hi,arm,extract_target _ (by decide)] <;> decide

theorem flag_le (x : Nat) : flag x ≤ 1 := by unfold flag; split <;> decide

private theorem hit_le (h : ∀ l < n, item x l < 2^78) (hi : i<n) :
    item (hit n x) i ≤ 1 := by rw [hit_item h hi]; exact flag_le _

private theorem sum4 (ha : ∀ l < n, item a l ≤ 1) (hb : ∀ l < n, item b l ≤ 1)
    (hc : ∀ l < n, item c l ≤ 1) (hd : ∀ l < n, item d l ≤ 1) (hi : i<n) :
    item (a+b+c+d) i = item a i + item b i + item c i + item d i := by
  have ab (l) (hl : l<n) : item (a+b) l = item a l + item b l :=
    item_add (fun j hj ↦ by have := ha j hj; have := hb j hj; omega) hl
  have abc (l) (hl : l<n) : item (a+b+c) l = item a l + item b l + item c l := by
    rw [item_add _ hl,ab l hl]
    intro j hj
    rw [ab j hj]
    have := ha j hj
    have := hb j hj
    have := hc j hj
    omega
  rw [item_add _ hi,abc i hi]
  intro j hj
  rw [abc j hj]
  have := ha j hj
  have := hb j hj
  have := hc j hj
  have := hd j hj
  omega

private theorem bits3 (ha : ∀ l < n, item a l ≤ 1) (hb : ∀ l < n, item b l ≤ 1)
    (hc : ∀ l < n, item c l ≤ 1) (hi : i<n) :
    item (a+2*b+4*c) i = item a i + 2*item b i + 4*item c i := by
  have lb (l) (hl : l<n) : item (2*b) l = 2*item b l :=
    item_mul (fun j hj ↦ by have := hb j hj; omega) hl
  have lc (l) (hl : l<n) : item (4*c) l = 4*item c l :=
    item_mul (fun j hj ↦ by have := hc j hj; omega) hl
  have ab (l) (hl : l<n) : item (a+2*b) l = item a l + 2*item b l := by
    rw [item_add _ hl,lb l hl]
    intro j hj
    rw [lb j hj]
    have := ha j hj
    have := hb j hj
    omega
  rw [item_add _ hi,ab i hi,lc i hi]
  intro j hj
  rw [ab j hj,lc j hj]
  have := ha j hj
  have := hb j hj
  have := hc j hj
  omega

theorem ordinary_item (s g : Nat) (hi : i<n) :
    item (ordinaryVec n s g) i = r0 (item s i) (target (item g i)) := by
  have low (v : Nat) (l) (hl : l<n) : item (v &&& core n s) l < 2^78 := by
    rw [item_and,item_core s hl]
    exact lt_of_le_of_lt Nat.and_le_right ((base_lt _).trans (by decide))
  rw [ordinaryVec,sum4 (fun _ hl ↦ hit_le (low _) hl) (fun _ hl ↦ hit_le (low _) hl)
    (fun _ hl ↦ hit_le (low _) hl) (fun _ hl ↦ hit_le (low _) hl) hi]
  simp only [hit_item (low _) hi,item_and,item_east g hi,item_west g hi,
    item_north g hi,item_south g hi,item_core s hi,r0,useBase]

theorem extra_item (s g : Nat) (hi : i<n) :
    item (extraVec n s g) i = extraBits (item s i) (target (item g i)) := by
  let v := east n g ||| west n g ||| north n g ||| south n g
  have low (j : Nat) (hj : j<3) (l) (hl : l<n) :
      item (special n s j &&& v) l < 2^78 := by
    rw [item_and,item_special _ hj hl]
    exact lt_of_le_of_lt Nat.and_le_left ((tag_lt ..).trans (by decide))
  have read (j : Nat) (hj : j<3) :
      item (hit n (special n s j &&& v)) i = useTag (item s i) (target (item g i)) j := by
    rw [hit_item (low j hj) hi,item_and,item_special _ hj hi]
    simp only [v,item_or,item_east g hi,item_west g hi,item_north g hi,item_south g hi,
      useTag,arms]
  unfold extraVec
  rw [bits3 (fun _ hl ↦ hit_le (low 0 (by decide)) hl)
    (fun _ hl ↦ hit_le (low 1 (by decide)) hl) (fun _ hl ↦ hit_le (low 2 (by decide)) hl) hi,
    read 0 (by decide),read 1 (by decide),read 2 (by decide)]
  rfl

theorem distinct_item {s : Nat} (ok : distinct n s = true) (hi : i<n) :
    DisjointTags (item s i) := by
  unfold distinct at ok
  have h := congrArg (fun z ↦ item z i) (beq_iff_eq.mp ok)
  simpa only [DisjointTags,item_or,item_and,item_zero,item_core s hi,
    item_special s (by decide : 0<3) hi,item_special s (by decide : 1<3) hi,
    item_special s (by decide : 2<3) hi] using h

structure Good (s t g : Nat) : Prop where
  disjoint : DisjointTags s
  baseRate : ordinary g = r0 s (target g)
  tagRate : extra g = extraBits s (target g)
  single : target g ≠ 0 → target g = 2^(target g).log2
  transfer : target g ≠ 0 → Supply s t g

theorem good_item {n src dst group i : Nat} (ok : check n src dst group = true) (hi : i<n) :
    Good (item src i) (item dst i) (item group i) := by
  simp only [check,Bool.and_eq_true,beq_iff_eq] at ok
  obtain ⟨⟨⟨⟨⟨one,dis⟩,_⟩,ord⟩,bonus⟩,supp⟩ := ok
  refine ⟨distinct_item dis hi,?_,?_,single_item one hi,support_item _ _ supp hi⟩
  · have eq := congrArg (fun z ↦ item z i) ord
    rw [ordinary_item _ _ hi,item_fields _ (by decide : 95+3 ≤ 640) hi] at eq
    exact eq.symm
  · have eq := congrArg (fun z ↦ item z i) bonus
    rw [extra_item _ _ hi,item_fields _ (by decide : 98+3 ≤ 640) hi] at eq
    exact eq.symm

theorem zero_rate {n src dst group i m : Nat} (ok : check n src dst group = true)
    (hi : i<n) (zero : target (item group i) = 0) : rate (item group i) m = 0 := by
  have good := good_item ok hi
  simp [rate,additional,good.baseRate,good.tagRate,zero,r0,extraBits,useBase,useTag,
    arms,arm,rotate_zero,extract,flag]

end WideGeo
