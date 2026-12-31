import Q7LagTape27
import Q7LagTape28

namespace EdenQuad.Propagate.Cert
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 50000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem check28 : TestGrid 27 a27 a28 m28 cost28 := by
  unfold TestGrid
  intro u
  fin_cases u <;> decide +kernel

theorem step28 : Step 27 a27 a28 :=
  ⟨safe27, safe28, m28, cost28, small28, le28, bound28, check28⟩

end EdenQuad.Propagate.Cert
#print axioms EdenQuad.Propagate.Cert.check28
#print axioms EdenQuad.Propagate.Cert.step28
