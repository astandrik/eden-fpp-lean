import Projection01
import AtomMass01

/-! The exact ℓ¹ allowance before matrix rounding. -/

namespace EdenForty
set_option autoImplicit false

theorem projection01_abs_sum (q : View) (lo : ℤ) (n : ℕ) :
    ∑ i ∈ Finset.range (3*n), |projection01 q lo i| ≤ ((n : ℤ)+1) * 10^52 := by
  have h := view01_abs_sum q lo n
  have hp : (0 : ℝ) < 10^52 := by norm_num
  simp_rw [view01_projection, abs_div, abs_of_pos hp] at h
  rw [← Finset.sum_div] at h
  exact_mod_cast (div_le_iff₀ hp).mp h

/-- A certified dyadic envelope bounds the integer projections of every pair of views. -/
theorem projection01_cap (d : ℕ) (A : ℕ → ℕ → ℤ)
    (proof : EdenPrice.Certified EdenPrice.g01 d A) (budget : 0 ≤ EdenPrice.cap d)
    (x y : View) :
    EdenPrice.contact (Finset.range (3*(133+d))) (Finset.range 399) A
      (projection01 x (-(d:ℤ)-61)) (projection01 y (-61)) * EdenPrice.scaleT^2 ≤
      EdenPrice.cap d * (EdenPrice.denom^2)^2 :=
  EdenPrice.bound_of_certified EdenPrice.g01 d A proof budget _ _
    (projection01_fits x _ _) (projection01_fits y _ _)

end EdenForty

#check EdenForty.projection01_abs_sum
#check EdenForty.projection01_cap
#print axioms EdenForty.projection01_abs_sum
#print axioms EdenForty.projection01_cap
