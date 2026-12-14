import GeoLanes

/-! Four independent 80-bit subfields of each 640-bit group. -/
namespace WideGeo
set_option exponentiation.threshold 1024
set_option maxHeartbeats 1500000

variable {n x y a b c d i j k : Nat}

theorem lane_item (x i : Nat) (hj : j < 8) :
    Wide.lane (item x i) j = Wide.lane x (8*i+j) := by
  apply Nat.eq_of_testBit_eq
  intro r
  simp only [Wide.lane,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,item_bit]
  by_cases hr : r < 80
  · rw [show 80*(8*i+j)+r = 640*i+(80*j+r) by omega]
    simp [hr,show 80*j+r < 640 by omega]
  · simp [hr]

theorem sub_mux (g x y i j : Nat) (hk : k < 640) (hi : i < n) (hj : j < 8) :
    Wide.lane (mux n g k x y) (8*i+j) =
      if (item g i).testBit k then Wide.lane x (8*i+j) else Wide.lane y (8*i+j) := by
  rw [← lane_item _ _ hj,item_mux g x y hk hi]
  split <;> rw [lane_item _ _ hj]

def quad (a b c d : Nat) := a ||| (b <<< 80) ||| (c <<< 160) ||| (d <<< 240)

def component (a b c d j : Nat) :=
  if j = 0 then a else if j = 1 then b else if j = 2 then c else d

private theorem component_one (x : Nat) (hx : x < 2^80) (i j : Nat) :
    Wide.lane (x <<< (80*i)) j = if j = i then x else 0 := by
  by_cases h : i ≤ j
  · rw [Wide.lane_shift_left _ _ _ h]
    split
    next e =>
      rw [e,Nat.sub_self]
      simpa only [Wide.lane,Nat.mul_zero,Nat.shiftRight_zero] using Nat.mod_eq_of_lt hx
    next e => exact Wide.lane_high (n:=1) hx (by omega)
  · rw [Wide.lane_shift_left_zero _ _ _ (by omega),if_neg (by omega)]

theorem lane_quad (ha : a < 2^80) (hb : b < 2^80) (hc : c < 2^80) (hd : d < 2^80)
    (hj : j < 4) :
    Wide.lane (quad a b c d) j = component a b c d j := by
  have ea := component_one a ha 0 j
  simp only [Nat.mul_zero,Nat.shiftLeft_zero] at ea
  have eb := component_one b hb 1 j
  have ec := component_one c hc 2 j
  have ed := component_one d hd 3 j
  change Wide.lane (b <<< 80) j = _ at eb
  change Wide.lane (c <<< 160) j = _ at ec
  change Wide.lane (d <<< 240) j = _ at ed
  simp only [quad,Wide.lane_or,ea,eb,ec,ed]
  have z : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
  rcases z with rfl|rfl|rfl|rfl <;> simp [component]

theorem item_quad (a : Nat) (hb : ∀ l < n, item b l < 2^80)
    (hc : ∀ l < n, item c l < 2^80) (hd : ∀ l < n, item d l < 2^80) (hi : i < n) :
    item (quad a b c d) i = quad (item a i) (item b i) (item c i) (item d i) := by
  have bound {x t : Nat} (hx : ∀ l < n, item x l < 2^80) (ht : 80 ≤ 640-t)
      (l : Nat) (hl : l<n) : item x l < 2^(640-t) :=
    (hx l hl).trans_le (Nat.pow_le_pow_right (by decide) ht)
  rw [quad,item_or,item_or,item_or,item_left (by decide : 80 ≤ 640) (bound hb (by decide)) hi,
    item_left (by decide : 160 ≤ 640) (bound hc (by decide)) hi,
    item_left (by decide : 240 ≤ 640) (bound hd (by decide)) hi]
  rfl

theorem sub_quad (ha : ∀ l < n, item a l < 2^80) (hb : ∀ l < n, item b l < 2^80)
    (hc : ∀ l < n, item c l < 2^80) (hd : ∀ l < n, item d l < 2^80)
    (hi : i < n) (hj : j < 4) : Wide.lane (quad a b c d) (8*i+j) =
    component (item a i) (item b i) (item c i) (item d i) j := by
  rw [← lane_item _ _ (by omega : j<8),item_quad _ hb hc hd hi,
    lane_quad (ha i hi) (hb i hi) (hc i hi) (hd i hi) hj]

def part (s j : Nat) := component (base s) (tag s 0) (tag s 1) (tag s 2) j

theorem sub_pack (s : Nat) (hi : i < n) (hj : j < 4) :
    Wide.lane (pack n s) (8*i+j) = part (item s i) j := by
  have small (l) (hl : l<n) : item (core n s) l < 2^80 := by
    rw [item_core _ hl]
    exact (base_lt _).trans (by decide)
  have st (z : Nat) (hz : z < 3) (l) (hl : l<n) : item (special n s z) l < 2^80 := by
    rw [item_special _ hz hl]
    exact (tag_lt ..).trans (by decide)
  change Wide.lane (quad (core n s) (special n s 0) (special n s 1) (special n s 2)) _ = _
  rw [sub_quad small (st 0 (by decide)) (st 1 (by decide)) (st 2 (by decide)) hi hj,
    item_core s hi,item_special s (by decide : 0<3) hi,item_special s (by decide : 1<3) hi,
    item_special s (by decide : 2<3) hi]
  rfl

theorem sub_left (x : Nat) (hk : k ≤ 80) (ha : a < 2^(80-k)) (hi : i<n) :
    Wide.lane ((x &&& Wide.splat n a) <<< k) i = (Wide.lane x i &&& a) <<< k := by
  have ha' := ha.trans_le (Nat.pow_le_pow_right (by decide : (0:Nat)<2) (Nat.sub_le 80 k))
  have ok (l) (hl : l<n) : Wide.lane (x &&& Wide.splat n a) l * 2^k < 2^80 := by
    rw [Wide.lane_and,Wide.lane_splat ha' hl]
    have h := Nat.mul_lt_mul_of_pos_right (lt_of_le_of_lt (Nat.and_le_right
      (n := Wide.lane x l) (m := a)) ha) (Nat.two_pow_pos k)
    rw [← Nat.pow_add,Nat.sub_add_cancel hk] at h
    exact h
  rw [Nat.shiftLeft_eq,Wide.lane_mul_right ok hi,Wide.lane_and,Wide.lane_splat ha' hi,
    Nat.shiftLeft_eq]

theorem sub_right (x : Nat) (ha : a < 2^(80-k)) (hi : i<n) :
    Wide.lane ((x >>> k) &&& Wide.splat n a) i = (Wide.lane x i >>> k) &&& a := by
  have ha' := ha.trans_le (Nat.pow_le_pow_right (by decide : (0:Nat)<2) (Nat.sub_le 80 k))
  rw [Wide.lane_and,Wide.lane_splat ha' hi]
  apply Nat.eq_of_testBit_eq
  intro r
  simp only [Nat.testBit_and,Wide.lane,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight]
  by_cases hr : k+r < 80
  · rw [show 80*i+(k+r)=k+(80*i+r) by omega]
    simp [hr, show r<80 by omega]
  · have off := Nat.testBit_lt_two_pow
      (ha.trans_le (Nat.pow_le_pow_right (by decide) (by omega : 80-k ≤ r)))
    simp [off]

end WideGeo
