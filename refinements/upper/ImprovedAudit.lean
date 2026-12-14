import Improved
open OAI.PlanarFPP
set_option maxRecDepth 8192
set_option maxHeartbeats 5000000

example : Tight.Complete 0 6567 := Tight.AllMargins
example : actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ (1739813255:ℝ)/4000000043 :=
  Tight.upper
example : actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) < (983429442953:ℝ)/2261000000000 :=
  Tight.upper_540
example : actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) < (87:ℝ)/200 := Tight.strict

#check Tight.AllMargins
#check Tight.strengthened
#check Tight.upper
#check Tight.upper_540
#check Tight.strict
#print axioms Tight.AllMargins
#print axioms Tight.strengthened
#print axioms Tight.upper
#print axioms Tight.upper_540
#print axioms Tight.strict
