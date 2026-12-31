import Q7LagTape20
import Q7LagTape21

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check21 : TestGrid 20 a20 a21 m21 cost21 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step21 : Step 20 a20 a21 :=
  ⟨safe20, safe21, m21, cost21, small21, le21, bound21, check21⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check21
#print axioms EdenQuad.Propagate.Cert.step21
