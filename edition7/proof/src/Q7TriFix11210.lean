import Q7TriTree11210
import Q7SRaw1121

namespace EdenSeven.Reprice.Bill11210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11210 EdenSeven.Reprice.V1121
theorem repaired : repairs 11 flagL payL payR c1121 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill11210
#print axioms EdenSeven.Reprice.Bill11210.repaired
