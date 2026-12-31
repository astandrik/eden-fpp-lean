import Q7LagTape17
import Q7LagTape18

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check18 : TestGrid 17 a17 a18 m18 cost18 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step18 : Step 17 a17 a18 :=
  ⟨safe17, safe18, m18, cost18, small18, le18, bound18, check18⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check18
#print axioms EdenQuad.Propagate.Cert.step18
