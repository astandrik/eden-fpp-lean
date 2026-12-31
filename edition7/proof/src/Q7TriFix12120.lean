import Q7TriTree12120
import Q7SRaw1212

namespace EdenSeven.Reprice.Bill12120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12120 EdenSeven.Reprice.V1212
theorem repaired : repairs 12 flagL payL payR c1212 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill12120
#print axioms EdenSeven.Reprice.Bill12120.repaired
