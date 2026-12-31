import Q7LagTape53
import Q7LagTape54

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check54 : TestGrid 53 a53 a54 m54 cost54 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step54 : Step 53 a53 a54 :=
  ⟨safe53, safe54, m54, cost54, small54, le54, bound54, check54⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check54
#print axioms EdenQuad.Propagate.Cert.step54
