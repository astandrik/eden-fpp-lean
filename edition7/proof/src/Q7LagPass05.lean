import Q7LagTape04
import Q7LagTape05

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check05 : TestGrid 4 a04 a05 m05 cost05 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step05 : Step 4 a04 a05 :=
  ⟨safe04, safe05, m05, cost05, small05, le05, bound05, check05⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check05
#print axioms EdenQuad.Propagate.Cert.step05
