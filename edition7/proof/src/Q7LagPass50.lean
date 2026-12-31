import Q7LagTape49
import Q7LagTape50

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check50 : TestGrid 49 a49 a50 m50 cost50 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step50 : Step 49 a49 a50 :=
  ⟨safe49, safe50, m50, cost50, small50, le50, bound50, check50⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check50
#print axioms EdenQuad.Propagate.Cert.step50
