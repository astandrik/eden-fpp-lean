import Q7TriTree11010
import Q7SRaw1101

namespace EdenSeven.Reprice.Bill11010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11010 EdenSeven.Reprice.V1101
theorem repaired : repairs 11 flagL payL payR c1101 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill11010
#print axioms EdenSeven.Reprice.Bill11010.repaired
