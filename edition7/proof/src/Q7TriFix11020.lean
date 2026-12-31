import Q7TriTree11020
import Q7SRaw1102

namespace EdenSeven.Reprice.Bill11020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11020 EdenSeven.Reprice.V1102
theorem repaired : repairs 11 flagL payL payR c1102 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill11020
#print axioms EdenSeven.Reprice.Bill11020.repaired
