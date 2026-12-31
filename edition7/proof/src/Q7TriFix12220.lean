import Q7TriTree12220
import Q7SRaw1222

namespace EdenSeven.Reprice.Bill12220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12220 EdenSeven.Reprice.V1222
theorem repaired : repairs 12 flagL payL payR c1222 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill12220
#print axioms EdenSeven.Reprice.Bill12220.repaired
