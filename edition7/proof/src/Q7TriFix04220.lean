import Q7TriTree04220
import Q7SRaw0422

namespace EdenSeven.Reprice.Bill04220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04220 EdenSeven.Reprice.V0422
theorem repaired : repairs 4 flagL payL payR c0422 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill04220
#print axioms EdenSeven.Reprice.Bill04220.repaired
