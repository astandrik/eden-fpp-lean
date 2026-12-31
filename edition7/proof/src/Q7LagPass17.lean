import Q7LagTape16
import Q7LagTape17

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check17 : TestGrid 16 a16 a17 m17 cost17 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step17 : Step 16 a16 a17 :=
  ⟨safe16, safe17, m17, cost17, small17, le17, bound17, check17⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check17
#print axioms EdenQuad.Propagate.Cert.step17
