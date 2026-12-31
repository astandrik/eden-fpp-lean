import Q7TriTree05230
import Q7SRaw0523

namespace EdenSeven.Reprice.Bill05230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05230 EdenSeven.Reprice.V0523
theorem repaired : repairs 5 flagL payL payR c0523 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill05230
#print axioms EdenSeven.Reprice.Bill05230.repaired
