import Q7LagTape01
import Q7LagTape02

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check02 : TestGrid 1 a01 a02 m02 cost02 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step02 : Step 1 a01 a02 :=
  ⟨safe01, safe02, m02, cost02, small02, le02, bound02, check02⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check02
#print axioms EdenQuad.Propagate.Cert.step02
