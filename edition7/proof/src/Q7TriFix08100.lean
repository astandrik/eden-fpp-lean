import Q7TriTree08100
import Q7SRaw0810

namespace EdenSeven.Reprice.Bill08100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08100 EdenSeven.Reprice.V0810
theorem repaired : repairs 8 flagL payL payR c0810 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill08100
#print axioms EdenSeven.Reprice.Bill08100.repaired
