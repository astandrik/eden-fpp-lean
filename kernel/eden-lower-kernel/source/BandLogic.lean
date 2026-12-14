import BandOps

/-! Exact per-lane interpretation of comparison, source blocks and shift masks. -/
namespace EdenBands
open EdenBaseFast Wide

variable {n x y i s : Nat}

theorem lane_bit (x i r : Nat) :
    (lane x i).testBit r = (decide (r < 80) && x.testBit (80*i+r)) := EdenReads.bit x i r

theorem bit_pick (v : Nat) (hi : i < n) :
    lane ((v >>> 79) &&& ones n) i = if (lane v i).testBit 79 then 1 else 0 := by
  rw [lane_and, lane_ones hi]
  apply Nat.eq_of_testBit_eq
  intro j
  cases j with
  | zero =>
    rw [Nat.testBit_and, lane_bit, lane_bit]
    rw [Nat.testBit_shiftRight, Nat.add_zero, Nat.add_comm 79]
    cases v.testBit (80*i+79) <;> decide
  | succ j =>
    rw [Nat.testBit_and]
    have one : (1:Nat).testBit (j+1) = false :=
      Nat.testBit_lt_two_pow (Nat.one_lt_two_pow (by omega))
    split <;> simp [one]

def Small (n x : Nat) : Prop := ∀ j < n, lane x j < lim

theorem testMask_eq (hx : Small n x) (hsmall : x < 2^(80*n)) (hy : Small n y)
    (hs : s ≤ 14) (hi : i < n) :
    lane (testMask n s x y) i = if lane x i + s ≤ lane y i then 2^80 - 1 else 0 := by
  let v := y + splat n (2^79-s) - x
  have hc : 2^79-s < (2:Nat)^80 := by omega
  have add (j : Nat) (hj : j < n) :
      lane (y + splat n (2^79-s)) j = lane y j + (2^79-s) := by
    rw [lane_add (n := n) _ hj, lane_splat hc hj]
    intro l hl
    have le : lane y l < 2^47 := hy _ hl
    rw [lane_splat hc hl]
    omega
  have ok (j : Nat) (hj : j < n) : lane x j ≤ lane (y + splat n (2^79-s)) j := by
    have h : lane x j < 2^47 := hx _ hj
    rw [add j hj]
    omega
  have hv : lane v i = lane y i + (2^79-s) - lane x i := by
    rw [show v = _ from rfl, lane_sub (le_of_lanes hsmall ok) ok hi, add i hi]
  have mul (j : Nat) (hj : j < n) :
      lane ((v >>> 79) &&& ones n) j * (2^80-1) < 2^80 := by
    rw [bit_pick v hj]
    split <;> decide
  change lane (((v >>> 79) &&& ones n) * (2^80-1)) i = _
  rw [lane_mul_right mul hi, bit_pick v hi]
  by_cases h : lane x i + s ≤ lane y i
  · have hb := Nat.testBit_of_two_pow_le_and_two_pow_add_one_gt
      (show 2^79 ≤ lane v i by omega) (lane_lt v i)
    simp [hb, h]
  · have hb := Nat.testBit_lt_two_pow (show lane v i < 2^79 by omega)
    simp [hb, h]

theorem pick_eq (hx : Small n x) (hsmall : x < 2^(80*n)) (hy : Small n y)
    (hs : s ≤ 14) (hi : i < n) (h l : Nat) :
    lane (pick n s x y h l) i =
      if lane x i + s ≤ lane y i then lane h i else lane l i := by
  rw [pick, lane_xor, lane_and, testMask_eq hx hsmall hy hs hi]
  split
  · rw [Nat.and_two_pow_sub_one_of_lt_two_pow (lane_lt _ _), lane_xor, Nat.xor_assoc,
      Nat.xor_self, Nat.xor_zero]
  · rw [Nat.and_zero, Nat.zero_xor]

theorem trim_lt (n x : Nat) : trim n x < 2^(80*n) := by
  rw [trim, Nat.shiftLeft_eq, Nat.one_mul]
  exact Nat.mod_lt _ (Nat.two_pow_pos _)

theorem lane_trim (x : Nat) (hi : i < n) : lane (trim n x) i = lane x i := by
  apply EdenReads.lane_ext
  intro r hr
  simp [trim, Nat.shiftLeft_eq 1, show 80*i+r < 80*n by omega]

theorem lane_block (a x : Nat) (hi : i < n) :
    lane (block n a x) i = lane x (a+i) := by
  rw [block, lane_trim _ hi, lane_shift_right]

theorem low_small (n x : Nat) : Small n (low n x) := by
  intro i hi
  rw [low, lane_and, lane_splat (by decide : lim-1 < 2^80) hi]
  exact Nat.lt_of_le_of_lt Nat.and_le_right (by decide)

theorem low_eq (hi : i < n) (hx : lane x i < lim) :
    lane (low n x) i = lane x i := by
  rw [low, lane_and, lane_splat (by decide : lim-1 < 2^80) hi]
  exact Nat.and_two_pow_sub_one_of_lt_two_pow hx

theorem small_zero (n : Nat) : Small n 0 := by
  intro i _
  simp [lane, lim]

theorem small_splat {v : Nat} (hv : v < lim) (n : Nat) : Small n (splat n v) := by
  intro i hi
  rw [lane_splat (hv.trans (by decide)) hi]
  exact hv

end EdenBands
