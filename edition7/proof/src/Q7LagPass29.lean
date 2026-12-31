import Q7LagTape28
import Q7LagTape29

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check29 : TestGrid 28 a28 a29 m29 cost29 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step29 : Step 28 a28 a29 :=
  ⟨safe28, safe29, m29, cost29, small29, le29, bound29, check29⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check29
#print axioms EdenQuad.Propagate.Cert.step29
