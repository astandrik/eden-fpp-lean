import Q7TriTree05110
import Q7SRaw0511

namespace EdenSeven.Reprice.Bill05110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05110 EdenSeven.Reprice.V0511
theorem repaired : repairs 5 flagL payL payR c0511 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill05110
#print axioms EdenSeven.Reprice.Bill05110.repaired
