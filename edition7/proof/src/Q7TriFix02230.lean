import Q7TriTree02230
import Q7SRaw0223

namespace EdenSeven.Reprice.Bill02230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02230 EdenSeven.Reprice.V0223
theorem repaired : repairs 2 flagL payL payR c0223 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill02230
#print axioms EdenSeven.Reprice.Bill02230.repaired
