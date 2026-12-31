import Q7LagTape54
import Q7LagTape55

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check55 : TestGrid 54 a54 a55 m55 cost55 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step55 : Step 54 a54 a55 :=
  ⟨safe54, safe55, m55, cost55, small55, le55, bound55, check55⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check55
#print axioms EdenQuad.Propagate.Cert.step55
