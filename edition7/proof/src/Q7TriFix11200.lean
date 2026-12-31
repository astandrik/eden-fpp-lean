import Q7TriTree11200
import Q7SRaw1120

namespace EdenSeven.Reprice.Bill11200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11200 EdenSeven.Reprice.V1120
theorem repaired : repairs 11 flagL payL payR c1120 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill11200
#print axioms EdenSeven.Reprice.Bill11200.repaired
