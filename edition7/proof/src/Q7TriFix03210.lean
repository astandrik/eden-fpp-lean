import Q7TriTree03210
import Q7SRaw0321

namespace EdenSeven.Reprice.Bill03210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03210 EdenSeven.Reprice.V0321
theorem repaired : repairs 3 flagL payL payR c0321 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill03210
#print axioms EdenSeven.Reprice.Bill03210.repaired
