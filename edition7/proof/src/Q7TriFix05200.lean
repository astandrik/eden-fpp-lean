import Q7TriTree05200
import Q7SRaw0520

namespace EdenSeven.Reprice.Bill05200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05200 EdenSeven.Reprice.V0520
theorem repaired : repairs 5 flagL payL payR c0520 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill05200
#print axioms EdenSeven.Reprice.Bill05200.repaired
