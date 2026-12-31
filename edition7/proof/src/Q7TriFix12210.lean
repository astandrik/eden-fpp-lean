import Q7TriTree12210
import Q7SRaw1221

namespace EdenSeven.Reprice.Bill12210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12210 EdenSeven.Reprice.V1221
theorem repaired : repairs 12 flagL payL payR c1221 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill12210
#print axioms EdenSeven.Reprice.Bill12210.repaired
