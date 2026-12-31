import Q7TriTree05220
import Q7SRaw0522

namespace EdenSeven.Reprice.Bill05220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05220 EdenSeven.Reprice.V0522
theorem repaired : repairs 5 flagL payL payR c0522 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill05220
#print axioms EdenSeven.Reprice.Bill05220.repaired
