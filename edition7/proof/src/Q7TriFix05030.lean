import Q7TriTree05030
import Q7SRaw0503

namespace EdenSeven.Reprice.Bill05030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05030 EdenSeven.Reprice.V0503
theorem repaired : repairs 5 flagL payL payR c0503 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill05030
#print axioms EdenSeven.Reprice.Bill05030.repaired
