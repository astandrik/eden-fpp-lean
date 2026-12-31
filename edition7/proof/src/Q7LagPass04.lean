import Q7LagTape03
import Q7LagTape04

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check04 : TestGrid 3 a03 a04 m04 cost04 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step04 : Step 3 a03 a04 :=
  ⟨safe03, safe04, m04, cost04, small04, le04, bound04, check04⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check04
#print axioms EdenQuad.Propagate.Cert.step04
