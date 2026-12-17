import IntImpulse01

/-! Shared polynomial statement of a complete 399-coordinate row. -/
namespace EdenForty.Packed
open Finset
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 10000

def radix : ℤ := 2^640

def target (d i : ℕ) : ℤ :=
  ∑ j ∈ range 399, matrixZ01 d i j * radix^j

def lineTarget (d : ℕ) (a : Atm) : ℤ :=
  ∑ j ∈ range 399, diffZ01 (-61) j (contactInt01 (-(d : ℤ)) 0 a) * radix^j

theorem target_pow (d i : ℕ) :
    target d i = ∑ j ∈ range 399, matrixZ01 d i j * (2 : ℤ)^(640*j) := by
  simp only [target, radix, pow_mul]

theorem target_diff (d i : ℕ) :
    target d i = diffZ01 (-(d : ℤ)-61) i (lineTarget d) := by
  unfold target matrixZ01
  by_cases c0 : i%3 = 0
  · simp only [diffZ01, impulseZ01, if_pos c0, weightZ01, lineTarget, sub_mul, add_mul,
      sum_sub_distrib, sum_add_distrib]
  by_cases c1 : i%3 = 1
  · simp only [diffZ01, impulseZ01, if_neg c0, if_pos c1, lineTarget, sub_mul, sum_sub_distrib]
  · simp only [diffZ01, impulseZ01, if_neg c0, if_neg c1, lineTarget, sub_mul, sum_sub_distrib]

end EdenForty.Packed
#check EdenForty.Packed.target_pow
#check EdenForty.Packed.target_diff
#print axioms EdenForty.Packed.target_pow
#print axioms EdenForty.Packed.target_diff
