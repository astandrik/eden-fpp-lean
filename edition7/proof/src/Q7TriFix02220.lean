import Q7TriTree02220
import Q7SRaw0222

namespace EdenSeven.Reprice.Bill02220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02220 EdenSeven.Reprice.V0222
theorem repaired : repairs 2 flagL payL payR c0222 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill02220
#print axioms EdenSeven.Reprice.Bill02220.repaired
