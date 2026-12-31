import Q7LagTape26
import Q7LagTape27

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check27 : TestGrid 26 a26 a27 m27 cost27 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step27 : Step 26 a26 a27 :=
  ⟨safe26, safe27, m27, cost27, small27, le27, bound27, check27⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check27
#print axioms EdenQuad.Propagate.Cert.step27
