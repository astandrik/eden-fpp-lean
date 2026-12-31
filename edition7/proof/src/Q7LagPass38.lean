import Q7LagTape37
import Q7LagTape38

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check38 : TestGrid 37 a37 a38 m38 cost38 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step38 : Step 37 a37 a38 :=
  ⟨safe37, safe38, m38, cost38, small38, le38, bound38, check38⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check38
#print axioms EdenQuad.Propagate.Cert.step38
