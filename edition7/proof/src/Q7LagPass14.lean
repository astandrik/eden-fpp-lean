import Q7LagTape13
import Q7LagTape14

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check14 : TestGrid 13 a13 a14 m14 cost14 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step14 : Step 13 a13 a14 :=
  ⟨safe13, safe14, m14, cost14, small14, le14, bound14, check14⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check14
#print axioms EdenQuad.Propagate.Cert.step14
