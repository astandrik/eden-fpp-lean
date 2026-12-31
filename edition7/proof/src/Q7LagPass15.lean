import Q7LagTape14
import Q7LagTape15

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check15 : TestGrid 14 a14 a15 m15 cost15 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step15 : Step 14 a14 a15 :=
  ⟨safe14, safe15, m15, cost15, small15, le15, bound15, check15⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check15
#print axioms EdenQuad.Propagate.Cert.step15
