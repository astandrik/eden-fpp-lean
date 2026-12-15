import EdenCommon
import TheoremTwoAudit
import TheoremTwoMargins

open MeasureTheory ProbabilityTheory OAI.PlanarFPP EdenCommon
namespace EdenReviewTwo
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

theorem second : Second := EdenFiniteDistance.theorem2
theorem five : Five := EdenFiniteDistance.tails
example : EdenFiniteDistance.Previous := EdenFiniteDistance.previous

end EdenReviewTwo
#check EdenReviewTwo.second
#check EdenReviewTwo.five
#print axioms EdenReviewTwo.second
#print axioms EdenReviewTwo.five
#print axioms EdenFiniteDistance.stronger
#print axioms EdenFiniteDistance.joint
#print axioms EdenFiniteDistance.previous
#print axioms EdenT2Review.minimum
#print axioms EdenTails.late_harris
#print axioms EdenT2.actual_bridge
