import Q7TriTree15310
import Q7SRaw1531

namespace EdenSeven.Reprice.Bill15310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15310 EdenSeven.Reprice.V1531
theorem repaired : repairs 15 flagL payL payR c1531 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill15310
#print axioms EdenSeven.Reprice.Bill15310.repaired
