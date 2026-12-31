import Q7LagTape19
import Q7LagTape20

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check20 : TestGrid 19 a19 a20 m20 cost20 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step20 : Step 19 a19 a20 :=
  ⟨safe19, safe20, m20, cost20, small20, le20, bound20, check20⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check20
#print axioms EdenQuad.Propagate.Cert.step20
