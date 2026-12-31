import Q7TriTree05130
import Q7SRaw0513

namespace EdenSeven.Reprice.Bill05130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05130 EdenSeven.Reprice.V0513
theorem repaired : repairs 5 flagL payL payR c0513 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill05130
#print axioms EdenSeven.Reprice.Bill05130.repaired
