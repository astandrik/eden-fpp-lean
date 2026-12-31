import Q7LagTape42
import Q7LagTape43

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check43 : TestGrid 42 a42 a43 m43 cost43 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step43 : Step 42 a42 a43 :=
  ⟨safe42, safe43, m43, cost43, small43, le43, bound43, check43⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check43
#print axioms EdenQuad.Propagate.Cert.step43
