import Q7TriTree11000
import Q7SRaw1100

namespace EdenSeven.Reprice.Bill11000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11000 EdenSeven.Reprice.V1100
theorem repaired : repairs 11 flagL payL payR c1100 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill11000
#print axioms EdenSeven.Reprice.Bill11000.repaired
