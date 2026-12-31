import Q7LagTape46
import Q7LagTape47

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check47 : TestGrid 46 a46 a47 m47 cost47 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step47 : Step 46 a46 a47 :=
  ⟨safe46, safe47, m47, cost47, small47, le47, bound47, check47⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check47
#print axioms EdenQuad.Propagate.Cert.step47
