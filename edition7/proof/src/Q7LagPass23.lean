import Q7LagTape22
import Q7LagTape23

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check23 : TestGrid 22 a22 a23 m23 cost23 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step23 : Step 22 a22 a23 :=
  ⟨safe22, safe23, m23, cost23, small23, le23, bound23, check23⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check23
#print axioms EdenQuad.Propagate.Cert.step23
