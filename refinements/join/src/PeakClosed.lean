import PeakAxis
import QuinnResult

/-! No external input. Both checks refer to the same padded integer tables.
The correction from unequal to equal peak slack leaves all those tables fixed. -/
namespace EdenRevision
open OAI.PlanarFPP
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

theorem sharp_lower :
    Real.log (100/59) / (4321247915177881/3147649367500000) ≤
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  EdenPeak.improved Quinn7463.g Quinn7463.f Quinn7463.R Quinn7463.checked Quinn7463.same

theorem decimal_lower :
    (384334085775197:ℝ)/1000000000000000 <
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  EdenPeak.lower Quinn7463.g Quinn7463.f Quinn7463.R Quinn7463.checked Quinn7463.same

end EdenRevision
#check EdenRevision.sharp_lower
#check EdenRevision.decimal_lower
#print axioms Quinn7463.checked
#print axioms Quinn7463.same
#print axioms EdenRevision.sharp_lower
#print axioms EdenRevision.decimal_lower
