import MeanV4

/-! A finite mean bound using only the proposed axial upper endpoint
from #12926 in the #897 schema as a hypothesis. The square radius and the tilt are unchanged. -/
open MeasureTheory EdenAxis
noncomputable section
namespace Eden897
set_option autoImplicit false
set_option maxHeartbeats 2000000

theorem mean_log :
    (12126179797:ℝ)/1000000000000 ≤ Real.log (1 + 122/10000) := by
  refine le_trans ?_ (EdenFitted.Rate.log_lb (by norm_num))
  norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ]

theorem mean_high
    (hi : EdenAxis.mu ≤ 10000000000000000000000000000 / 24395186016480318590202839368) :
    (∫ w, EdenAxis.point 1000000 w ∂EdenAxis.law) < 414962108/1000 := by
  have price := EdenV4.price (L:=500000) (by decide +kernel) (s:=122/10000) (by norm_num)
  rw [Nat.cast_ofNat,show (8:ℝ)*500000 = 4000000 by norm_num] at price
  have nonneg : 0 ≤ ∫ w, point 1000000 w ∂law :=
    integral_nonneg (fun w => (line_nonneg _ w).trans (cover _ w))
  have h := (mul_le_mul_of_nonneg_right mean_log nonneg).trans price
  linarith only [h,EdenV4.shell,hi]

end Eden897
#check Eden897.mean_high
#print axioms Eden897.mean_log
#print axioms Eden897.mean_high
