import Q7LagTape50
import Q7LagTape51

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check51 : TestGrid 50 a50 a51 m51 cost51 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step51 : Step 50 a50 a51 :=
  ⟨safe50, safe51, m51, cost51, small51, le51, bound51, check51⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check51
#print axioms EdenQuad.Propagate.Cert.step51
