import Q7LagTape09
import Q7LagTape10

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check10 : TestGrid 9 a09 a10 m10 cost10 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step10 : Step 9 a09 a10 :=
  ⟨safe09, safe10, m10, cost10, small10, le10, bound10, check10⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check10
#print axioms EdenQuad.Propagate.Cert.step10
