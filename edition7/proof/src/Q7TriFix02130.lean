import Q7TriTree02130
import Q7SRaw0213

namespace EdenSeven.Reprice.Bill02130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02130 EdenSeven.Reprice.V0213
theorem repaired : repairs 2 flagL payL payR c0213 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill02130
#print axioms EdenSeven.Reprice.Bill02130.repaired
