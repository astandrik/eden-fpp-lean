import Q7LagTape33
import Q7LagTape34

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check34 : TestGrid 33 a33 a34 m34 cost34 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step34 : Step 33 a33 a34 :=
  ⟨safe33, safe34, m34, cost34, small34, le34, bound34, check34⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check34
#print axioms EdenQuad.Propagate.Cert.step34
