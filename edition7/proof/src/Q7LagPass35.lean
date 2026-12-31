import Q7LagTape34
import Q7LagTape35

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check35 : TestGrid 34 a34 a35 m35 cost35 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step35 : Step 34 a34 a35 :=
  ⟨safe34, safe35, m35, cost35, small35, le35, bound35, check35⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check35
#print axioms EdenQuad.Propagate.Cert.step35
