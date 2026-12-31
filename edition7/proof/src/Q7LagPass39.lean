import Q7LagTape38
import Q7LagTape39

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check39 : TestGrid 38 a38 a39 m39 cost39 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step39 : Step 38 a38 a39 :=
  ⟨safe38, safe39, m39, cost39, small39, le39, bound39, check39⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check39
#print axioms EdenQuad.Propagate.Cert.step39
