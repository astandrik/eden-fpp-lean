import MeanInterval
import ReviewThree

/-! The enhanced two-sided mean bound in one Lean environment. The lower
bound uses the sharpened time constant. The upper bound uses the finite
point argument and no positive-moment table. -/
open MeasureTheory
namespace EdenWalk
set_option autoImplicit false
set_option maxHeartbeats 3200000

theorem precise_mean :
    384334085775197/1000000000 < (∫ w, point 1000000 w ∂law) ∧
    (∫ w, point 1000000 w ∂law) ≤ 43750757932/10^5 := by
  refine ⟨?_, EdenSlack.walk_mean⟩
  rw [mean]
  exact EdenReviewThree.mean

theorem precise_steps :
    384334085775197/1000000000 < (∫ w, EdenCommon.T 1000000 w ∂EdenCommon.P) ∧
    (∫ w, EdenCommon.T 1000000 w ∂EdenCommon.P) ≤ 43750757932/10^5 :=
  ⟨EdenReviewThree.mean, EdenSlack.finite_mean⟩

end EdenWalk

#check EdenWalk.precise_mean
#check EdenWalk.precise_steps
#print axioms EdenWalk.precise_mean
#print axioms EdenWalk.precise_steps
