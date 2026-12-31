import Q7TriTree15230
import Q7SRaw1523

namespace EdenSeven.Reprice.Bill15230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15230 EdenSeven.Reprice.V1523
theorem repaired : repairs 15 flagL payL payR c1523 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill15230
#print axioms EdenSeven.Reprice.Bill15230.repaired
