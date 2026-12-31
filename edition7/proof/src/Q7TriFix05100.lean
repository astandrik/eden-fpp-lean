import Q7TriTree05100
import Q7SRaw0510

namespace EdenSeven.Reprice.Bill05100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05100 EdenSeven.Reprice.V0510
theorem repaired : repairs 5 flagL payL payR c0510 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill05100
#print axioms EdenSeven.Reprice.Bill05100.repaired
