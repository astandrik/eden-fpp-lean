import Q7LagTape41
import Q7LagTape42

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check42 : TestGrid 41 a41 a42 m42 cost42 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step42 : Step 41 a41 a42 :=
  ⟨safe41, safe42, m42, cost42, small42, le42, bound42, check42⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check42
#print axioms EdenQuad.Propagate.Cert.step42
