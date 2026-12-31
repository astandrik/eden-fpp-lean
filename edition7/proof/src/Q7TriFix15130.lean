import Q7TriTree15130
import Q7SRaw1513

namespace EdenSeven.Reprice.Bill15130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15130 EdenSeven.Reprice.V1513
theorem repaired : repairs 15 flagL payL payR c1513 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill15130
#print axioms EdenSeven.Reprice.Bill15130.repaired
