import Q7LagTape29
import Q7LagTape30

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check30 : TestGrid 29 a29 a30 m30 cost30 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step30 : Step 29 a29 a30 :=
  ⟨safe29, safe30, m30, cost30, small30, le30, bound30, check30⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check30
#print axioms EdenQuad.Propagate.Cert.step30
