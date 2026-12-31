import Q7LagTape45
import Q7LagTape46

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check46 : TestGrid 45 a45 a46 m46 cost46 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step46 : Step 45 a45 a46 :=
  ⟨safe45, safe46, m46, cost46, small46, le46, bound46, check46⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check46
#print axioms EdenQuad.Propagate.Cert.step46
