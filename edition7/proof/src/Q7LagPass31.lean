import Q7LagTape30
import Q7LagTape31

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check31 : TestGrid 30 a30 a31 m31 cost31 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step31 : Step 30 a30 a31 :=
  ⟨safe30, safe31, m31, cost31, small31, le31, bound31, check31⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check31
#print axioms EdenQuad.Propagate.Cert.step31
