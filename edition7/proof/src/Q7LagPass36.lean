import Q7LagTape35
import Q7LagTape36

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check36 : TestGrid 35 a35 a36 m36 cost36 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step36 : Step 35 a35 a36 :=
  ⟨safe35, safe36, m36, cost36, small36, le36, bound36, check36⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check36
#print axioms EdenQuad.Propagate.Cert.step36
