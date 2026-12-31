import Q7LagTape18
import Q7LagTape19

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check19 : TestGrid 18 a18 a19 m19 cost19 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step19 : Step 18 a18 a19 :=
  ⟨safe18, safe19, m19, cost19, small19, le19, bound19, check19⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check19
#print axioms EdenQuad.Propagate.Cert.step19
