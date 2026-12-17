import Match839
import Semantics
import Joint897

/-! Both witnesses use the same FPP.μ. No numerical input is needed to identify it. -/
noncomputable section
open MeasureTheory ProbabilityTheory Filter IndependentAxis
open scoped Topology
namespace Eden897
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 8192

theorem identical : FPP.μ = EdenAxis.mu :=
  Match839.identify FPP.μ SquareAudit.limit

end Eden897
#print axioms Eden897.identical
