import Q7TriTree11100
import Q7SRaw1110

namespace EdenSeven.Reprice.Bill11100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11100 EdenSeven.Reprice.V1110
theorem repaired : repairs 11 flagL payL payR c1110 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill11100
#print axioms EdenSeven.Reprice.Bill11100.repaired
