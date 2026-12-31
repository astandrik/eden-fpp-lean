import Q7LagTape05
import Q7LagTape06

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check06 : TestGrid 5 a05 a06 m06 cost06 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step06 : Step 5 a05 a06 :=
  ⟨safe05, safe06, m06, cost06, small06, le06, bound06, check06⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check06
#print axioms EdenQuad.Propagate.Cert.step06
