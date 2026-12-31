import Q7TriTree02310
import Q7SRaw0231

namespace EdenSeven.Reprice.Bill02310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02310 EdenSeven.Reprice.V0231
theorem repaired : repairs 2 flagL payL payR c0231 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill02310
#print axioms EdenSeven.Reprice.Bill02310.repaired
