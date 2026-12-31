import Q7LagTape21
import Q7LagTape22

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check22 : TestGrid 21 a21 a22 m22 cost22 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step22 : Step 21 a21 a22 :=
  ⟨safe21, safe22, m22, cost22, small22, le22, bound22, check22⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check22
#print axioms EdenQuad.Propagate.Cert.step22
