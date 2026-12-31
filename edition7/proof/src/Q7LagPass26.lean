import Q7LagTape25
import Q7LagTape26

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check26 : TestGrid 25 a25 a26 m26 cost26 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step26 : Step 25 a25 a26 :=
  ⟨safe25, safe26, m26, cost26, small26, le26, bound26, check26⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check26
#print axioms EdenQuad.Propagate.Cert.step26
