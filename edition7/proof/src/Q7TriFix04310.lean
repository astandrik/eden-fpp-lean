import Q7TriTree04310
import Q7SRaw0431

namespace EdenSeven.Reprice.Bill04310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04310 EdenSeven.Reprice.V0431
theorem repaired : repairs 4 flagL payL payR c0431 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill04310
#print axioms EdenSeven.Reprice.Bill04310.repaired
