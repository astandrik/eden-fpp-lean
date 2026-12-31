import Q7LagTape32
import Q7LagTape33

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check33 : TestGrid 32 a32 a33 m33 cost33 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step33 : Step 32 a32 a33 :=
  ⟨safe32, safe33, m33, cost33, small33, le33, bound33, check33⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check33
#print axioms EdenQuad.Propagate.Cert.step33
