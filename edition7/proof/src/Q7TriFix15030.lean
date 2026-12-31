import Q7TriTree15030
import Q7SRaw1503

namespace EdenSeven.Reprice.Bill15030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15030 EdenSeven.Reprice.V1503
theorem repaired : repairs 15 flagL payL payR c1503 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill15030
#print axioms EdenSeven.Reprice.Bill15030.repaired
