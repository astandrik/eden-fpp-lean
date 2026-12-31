import Q7LagTape52
import Q7LagTape53

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check53 : TestGrid 52 a52 a53 m53 cost53 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step53 : Step 52 a52 a53 :=
  ⟨safe52, safe53, m53, cost53, small53, le53, bound53, check53⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check53
#print axioms EdenQuad.Propagate.Cert.step53
