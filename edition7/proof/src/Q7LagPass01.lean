import Q7LagTape00
import Q7LagTape01

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check01 : TestGrid 0 a00 a01 m01 cost01 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step01 : Step 0 a00 a01 :=
  ⟨safe00, safe01, m01, cost01, small01, le01, bound01, check01⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check01
#print axioms EdenQuad.Propagate.Cert.step01
