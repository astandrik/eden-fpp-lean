import Q7LagTape24
import Q7LagTape25

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check25 : TestGrid 24 a24 a25 m25 cost25 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step25 : Step 24 a24 a25 :=
  ⟨safe24, safe25, m25, cost25, small25, le25, bound25, check25⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check25
#print axioms EdenQuad.Propagate.Cert.step25
