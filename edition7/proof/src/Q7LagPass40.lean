import Q7LagTape39
import Q7LagTape40

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check40 : TestGrid 39 a39 a40 m40 cost40 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step40 : Step 39 a39 a40 :=
  ⟨safe39, safe40, m40, cost40, small40, le40, bound40, check40⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check40
#print axioms EdenQuad.Propagate.Cert.step40
