import Q7TriTree11230
import Q7SRaw1123

namespace EdenSeven.Reprice.Bill11230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11230 EdenSeven.Reprice.V1123
theorem repaired : repairs 11 flagL payL payR c1123 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill11230
#print axioms EdenSeven.Reprice.Bill11230.repaired
