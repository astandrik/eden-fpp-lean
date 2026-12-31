import Q7TriTree02210
import Q7SRaw0221

namespace EdenSeven.Reprice.Bill02210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02210 EdenSeven.Reprice.V0221
theorem repaired : repairs 2 flagL payL payR c0221 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill02210
#print axioms EdenSeven.Reprice.Bill02210.repaired
