import Q7LagTape06
import Q7LagTape07

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check07 : TestGrid 6 a06 a07 m07 cost07 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step07 : Step 6 a06 a07 :=
  ⟨safe06, safe07, m07, cost07, small07, le07, bound07, check07⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check07
#print axioms EdenQuad.Propagate.Cert.step07
