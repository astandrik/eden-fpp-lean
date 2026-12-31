import Q7TriTree15200
import Q7SRaw1520

namespace EdenSeven.Reprice.Bill15200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15200 EdenSeven.Reprice.V1520
theorem repaired : repairs 15 flagL payL payR c1520 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill15200
#print axioms EdenSeven.Reprice.Bill15200.repaired
