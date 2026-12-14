import Grid
import WideProof

namespace EdenStencil
open EdenBaseFast Wide LatticeNums

def boxCheck (n x r : Nat) :=
  fits n x && leAll n (splat n (2^46-r)) x && leAll n x (splat n (2^46+r))

theorem box_ok {n x r i : Nat} (hr : r ≤ 2^46)
    (test : boxCheck n x r = true) (hi : i < n) :
    2^46-r ≤ lane x i ∧ lane x i ≤ 2^46+r := by
  have t (a : Nat) (ha : a ≤ 2^47) : fits n (splat n a) = true := by
    apply (fits_iff ..).mpr
    intro j hj
    rw [lane_splat (by omega) hj]
    omega
  simp only [boxCheck,Bool.and_eq_true] at test
  have hl := leAll_sound (t (2^46-r) (by omega)) test.1.1 test.1.2 i hi
  have hu := leAll_sound test.1.1 (t (2^46+r) (by omega)) test.2 i hi
  rw [lane_splat (by omega) hi] at hl hu
  exact ⟨hl,hu⟩

set_option maxHeartbeats 1500000
theorem g0box : boxCheck (count 0) (G 0) (2^38) = true := by decide +kernel
theorem u0box : boxCheck (count 0) (U 0) (2^42) = true := by decide +kernel
theorem g1box : boxCheck (count 1) (G 1) (2^38) = true := by decide +kernel
theorem u1box : boxCheck (count 1) (U 1) (2^42) = true := by decide +kernel
theorem g2box : boxCheck (count 2) (G 2) (2^38) = true := by decide +kernel
theorem u2box : boxCheck (count 2) (U 2) (2^42) = true := by decide +kernel
theorem g3box : boxCheck (count 3) (G 3) (2^38) = true := by decide +kernel
theorem u3box : boxCheck (count 3) (U 3) (2^42) = true := by decide +kernel
theorem g4box : boxCheck (count 4) (G 4) (2^38) = true := by decide +kernel
theorem g5box : boxCheck (count 5) (G 5) (2^38) = true := by decide +kernel
theorem u4box : boxCheck (count 4) (U 4) (2^42) = true := by decide +kernel
theorem u5box : boxCheck (count 5) (U 5) (2^42) = true := by decide +kernel

theorem gsmall {k i : Nat} (hk : k < 6) (hi : i < count k) :
    2^46 - 2^38 ≤ lane (G k) i ∧ lane (G k) i ≤ 2^46 + 2^38 := by
  apply box_ok (n:=count k) (by decide) _ hi
  match k with
  | 0 => exact g0box
  | 1 => exact g1box
  | 2 => exact g2box
  | 3 => exact g3box
  | 4 => exact g4box
  | 5 => exact g5box
  | _+6 => omega

theorem usmall {k i : Nat} (hk : k < 6) (hi : i < count k) :
    2^46 - 2^42 ≤ lane (U k) i ∧ lane (U k) i ≤ 2^46 + 2^42 := by
  apply box_ok (n:=count k) (by decide) _ hi
  match k with
  | 0 => exact u0box
  | 1 => exact u1box
  | 2 => exact u2box
  | 3 => exact u3box
  | 4 => exact u4box
  | 5 => exact u5box
  | _+6 => omega

#print axioms EdenStencil.gsmall
#print axioms EdenStencil.usmall
end EdenStencil
