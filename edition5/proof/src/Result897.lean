import Combine897
import MoreAxial

/-! Upper witness 12926 in the 897 schema. Each sign is checked in this build. -/
open MeasureTheory ProbabilityTheory Filter IndependentAxis
open scoped Topology
noncomputable section
namespace Eden897
set_option autoImplicit false
set_option maxHeartbeats 4000000

theorem upper : EdenAxis.mu ≤ (10000000000000000000000000000:ℝ)/24395186016480318590202839368 :=
  identical.ge.trans FPP.axial897_bound

end Eden897
#check Eden897.upper
#print axioms Eden897.upper
