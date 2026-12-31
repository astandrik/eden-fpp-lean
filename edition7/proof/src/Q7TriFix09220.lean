import Q7TriTree09220
import Q7SRaw0922

namespace EdenSeven.Reprice.Bill09220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09220 EdenSeven.Reprice.V0922
theorem repaired : repairs 9 flagL payL payR c0922 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill09220
#print axioms EdenSeven.Reprice.Bill09220.repaired
