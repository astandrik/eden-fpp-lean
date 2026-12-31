import Q7TriTree05120
import Q7SRaw0512

namespace EdenSeven.Reprice.Bill05120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05120 EdenSeven.Reprice.V0512
theorem repaired : repairs 5 flagL payL payR c0512 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill05120
#print axioms EdenSeven.Reprice.Bill05120.repaired
