import Q7LagTape07
import Q7LagTape08

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check08 : TestGrid 7 a07 a08 m08 cost08 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step08 : Step 7 a07 a08 :=
  ⟨safe07, safe08, m08, cost08, small08, le08, bound08, check08⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check08
#print axioms EdenQuad.Propagate.Cert.step08
