import Q7LagTape44
import Q7LagTape45

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check45 : TestGrid 44 a44 a45 m45 cost45 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step45 : Step 44 a44 a45 :=
  ⟨safe44, safe45, m45, cost45, small45, le45, bound45, check45⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check45
#print axioms EdenQuad.Propagate.Cert.step45
