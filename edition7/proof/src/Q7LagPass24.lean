import Q7LagTape23
import Q7LagTape24

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check24 : TestGrid 23 a23 a24 m24 cost24 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step24 : Step 23 a23 a24 :=
  ⟨safe23, safe24, m24, cost24, small24, le24, bound24, check24⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check24
#print axioms EdenQuad.Propagate.Cert.step24
