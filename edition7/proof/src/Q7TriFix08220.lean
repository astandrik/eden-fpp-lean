import Q7TriTree08220
import Q7SRaw0822

namespace EdenSeven.Reprice.Bill08220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08220 EdenSeven.Reprice.V0822
theorem repaired : repairs 8 flagL payL payR c0822 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill08220
#print axioms EdenSeven.Reprice.Bill08220.repaired
