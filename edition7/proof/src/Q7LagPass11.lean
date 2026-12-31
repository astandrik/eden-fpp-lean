import Q7LagTape10
import Q7LagTape11

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check11 : TestGrid 10 a10 a11 m11 cost11 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step11 : Step 10 a10 a11 :=
  ⟨safe10, safe11, m11, cost11, small11, le11, bound11, check11⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check11
#print axioms EdenQuad.Propagate.Cert.step11
