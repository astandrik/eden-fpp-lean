import Q7TriTree03120
import Q7SRaw0312

namespace EdenSeven.Reprice.Bill03120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03120 EdenSeven.Reprice.V0312
theorem repaired : repairs 3 flagL payL payR c0312 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill03120
#print axioms EdenSeven.Reprice.Bill03120.repaired
