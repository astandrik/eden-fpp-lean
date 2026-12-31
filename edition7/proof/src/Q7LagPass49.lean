import Q7LagTape48
import Q7LagTape49

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check49 : TestGrid 48 a48 a49 m49 cost49 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step49 : Step 48 a48 a49 :=
  ⟨safe48, safe49, m49, cost49, small49, le49, bound49, check49⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check49
#print axioms EdenQuad.Propagate.Cert.step49
