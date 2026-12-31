import Q7LagTape51
import Q7LagTape52

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check52 : TestGrid 51 a51 a52 m52 cost52 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step52 : Step 51 a51 a52 :=
  ⟨safe51, safe52, m52, cost52, small52, le52, bound52, check52⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check52
#print axioms EdenQuad.Propagate.Cert.step52
