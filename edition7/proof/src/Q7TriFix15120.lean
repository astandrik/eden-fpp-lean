import Q7TriTree15120
import Q7SRaw1512

namespace EdenSeven.Reprice.Bill15120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15120 EdenSeven.Reprice.V1512
theorem repaired : repairs 15 flagL payL payR c1512 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill15120
#print axioms EdenSeven.Reprice.Bill15120.repaired
