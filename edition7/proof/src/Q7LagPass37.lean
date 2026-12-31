import Q7LagTape36
import Q7LagTape37

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check37 : TestGrid 36 a36 a37 m37 cost37 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step37 : Step 36 a36 a37 :=
  ⟨safe36, safe37, m37, cost37, small37, le37, bound37, check37⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check37
#print axioms EdenQuad.Propagate.Cert.step37
