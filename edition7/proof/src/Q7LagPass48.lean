import Q7LagTape47
import Q7LagTape48

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check48 : TestGrid 47 a47 a48 m48 cost48 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step48 : Step 47 a47 a48 :=
  ⟨safe47, safe48, m48, cost48, small48, le48, bound48, check48⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check48
#print axioms EdenQuad.Propagate.Cert.step48
