import Q7LagTape08
import Q7LagTape09

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check09 : TestGrid 8 a08 a09 m09 cost09 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step09 : Step 8 a08 a09 :=
  ⟨safe08, safe09, m09, cost09, small09, le09, bound09, check09⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check09
#print axioms EdenQuad.Propagate.Cert.step09
