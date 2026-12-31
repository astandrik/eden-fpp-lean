import Q7LagTape11
import Q7LagTape12

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check12 : TestGrid 11 a11 a12 m12 cost12 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step12 : Step 11 a11 a12 :=
  ⟨safe11, safe12, m12, cost12, small12, le12, bound12, check12⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check12
#print axioms EdenQuad.Propagate.Cert.step12
