import Q7TriTree11120
import Q7SRaw1112

namespace EdenSeven.Reprice.Bill11120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11120 EdenSeven.Reprice.V1112
theorem repaired : repairs 11 flagL payL payR c1112 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill11120
#print axioms EdenSeven.Reprice.Bill11120.repaired
