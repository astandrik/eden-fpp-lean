import Q7TriTree11300
import Q7SRaw1130

namespace EdenSeven.Reprice.Bill11300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11300 EdenSeven.Reprice.V1130
theorem repaired : repairs 11 flagL payL payR c1130 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill11300
#print axioms EdenSeven.Reprice.Bill11300.repaired
