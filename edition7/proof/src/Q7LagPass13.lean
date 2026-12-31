import Q7LagTape12
import Q7LagTape13

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check13 : TestGrid 12 a12 a13 m13 cost13 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step13 : Step 12 a12 a13 :=
  ⟨safe12, safe13, m13, cost13, small13, le13, bound13, check13⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check13
#print axioms EdenQuad.Propagate.Cert.step13
