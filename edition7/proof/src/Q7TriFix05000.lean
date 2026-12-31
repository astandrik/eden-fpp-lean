import Q7TriTree05000
import Q7SRaw0500

namespace EdenSeven.Reprice.Bill05000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05000 EdenSeven.Reprice.V0500
theorem repaired : repairs 5 flagL payL payR c0500 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill05000
#print axioms EdenSeven.Reprice.Bill05000.repaired
