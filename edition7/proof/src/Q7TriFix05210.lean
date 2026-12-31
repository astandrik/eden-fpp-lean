import Q7TriTree05210
import Q7SRaw0521

namespace EdenSeven.Reprice.Bill05210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05210 EdenSeven.Reprice.V0521
theorem repaired : repairs 5 flagL payL payR c0521 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill05210
#print axioms EdenSeven.Reprice.Bill05210.repaired
