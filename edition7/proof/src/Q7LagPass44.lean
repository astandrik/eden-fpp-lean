import Q7LagTape43
import Q7LagTape44

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check44 : TestGrid 43 a43 a44 m44 cost44 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step44 : Step 43 a43 a44 :=
  ⟨safe43, safe44, m44, cost44, small44, le44, bound44, check44⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check44
#print axioms EdenQuad.Propagate.Cert.step44
