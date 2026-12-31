import X7Projection
import W7Distribution

/-! Geometry of clipped exterior windows. Weight missing beyond the upper endpoint
is kept in the denominator of the contact calculation. -/
namespace Signed1329
open Finset
set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 3000000

theorem M_positive : 0 < M := by decide +kernel

theorem weight_nonneg (d n i : ℕ) : 0 ≤ weight d n i := by
  by_cases hi : i < nx d
  · by_cases hn : n = 0
    · simp only [weight,hi,hn,if_true]
      split <;> first | exact M_positive.le | exact le_rfl
    · rw [weight_expansion d n i hi hn]
      refine sum_nonneg fun k hk ↦ ?_
      split
      · exact atomMass_nonneg n k (mem_range.mp hk)
      · exact le_rfl
  · simp [weight,hi]

theorem weight_sum (d n : ℕ) : ∑ i ∈ range (nx d), weight d n i ≤ M := by
  by_cases hn : n = 0
  · subst n
    simpa using (blankPrice d (fun _ ↦ 1)).le
  have h := window (d := d) hn (fun _ ↦ 1)
  simp only [one_mul, mul_ite, mul_one, mul_zero] at h
  rw [h,← atomMass_sum n]
  apply sum_le_sum
  intro k hk
  split
  · exact le_rfl
  · exact atomMass_nonneg n k (mem_range.mp hk)

end Signed1329
#print axioms Signed1329.weight_nonneg
#print axioms Signed1329.weight_sum
