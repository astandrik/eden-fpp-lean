import SharpUpper
import AllMargins

/-! The new axial upper endpoint in the original undirected exponential model.
Only the shared analytic base and the supplemental margin tests are used. -/
namespace Tight
open OAI.PlanarFPP
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

theorem upper :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 1739813255/4000000043 :=
  strengthened AllMargins

theorem improves :
    (1739813255:ℝ)/4000000043 < 983429442953/2261000000000 ∧
    (983429442953:ℝ)/2261000000000 < 434953314/1000000000 := by norm_num

theorem upper_540 :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) < 983429442953/2261000000000 :=
  upper.trans_lt improves.1

theorem strict :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) < 87/200 :=
  upper.trans_lt (by norm_num)

end Tight
