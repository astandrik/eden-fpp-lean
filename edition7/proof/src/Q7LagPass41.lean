import Q7LagTape40
import Q7LagTape41

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check41 : TestGrid 40 a40 a41 m41 cost41 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step41 : Step 40 a40 a41 :=
  ⟨safe40, safe41, m41, cost41, small41, le41, bound41, check41⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check41
#print axioms EdenQuad.Propagate.Cert.step41
