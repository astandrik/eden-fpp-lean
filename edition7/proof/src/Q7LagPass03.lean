import Q7LagTape02
import Q7LagTape03

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check03 : TestGrid 2 a02 a03 m03 cost03 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step03 : Step 2 a02 a03 :=
  ⟨safe02, safe03, m03, cost03, small03, le03, bound03, check03⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check03
#print axioms EdenQuad.Propagate.Cert.step03
