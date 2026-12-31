import Q7TriTree05300
import Q7SRaw0530

namespace EdenSeven.Reprice.Bill05300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05300 EdenSeven.Reprice.V0530
theorem repaired : repairs 5 flagL payL payR c0530 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill05300
#print axioms EdenSeven.Reprice.Bill05300.repaired
