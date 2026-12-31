import Q7TriTree12130
import Q7SRaw1213

namespace EdenSeven.Reprice.Bill12130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12130 EdenSeven.Reprice.V1213
theorem repaired : repairs 12 flagL payL payR c1213 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill12130
#print axioms EdenSeven.Reprice.Bill12130.repaired
