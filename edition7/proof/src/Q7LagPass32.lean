import Q7LagTape31
import Q7LagTape32

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check32 : TestGrid 31 a31 a32 m32 cost32 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step32 : Step 31 a31 a32 :=
  ⟨safe31, safe32, m32, cost32, small32, le32, bound32, check32⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check32
#print axioms EdenQuad.Propagate.Cert.step32
