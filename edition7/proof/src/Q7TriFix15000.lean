import Q7TriTree15000
import Q7SRaw1500

namespace EdenSeven.Reprice.Bill15000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15000 EdenSeven.Reprice.V1500
theorem repaired : repairs 15 flagL payL payR c1500 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill15000
#print axioms EdenSeven.Reprice.Bill15000.repaired
