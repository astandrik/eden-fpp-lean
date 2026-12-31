import Q7LagTape15
import Q7LagTape16

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check16 : TestGrid 15 a15 a16 m16 cost16 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step16 : Step 15 a15 a16 :=
  ⟨safe15, safe16, m16, cost16, small16, le16, bound16, check16⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check16
#print axioms EdenQuad.Propagate.Cert.step16
