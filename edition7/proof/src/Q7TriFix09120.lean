import Q7TriTree09120
import Q7SRaw0912

namespace EdenSeven.Reprice.Bill09120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09120 EdenSeven.Reprice.V0912
theorem repaired : repairs 9 flagL payL payR c0912 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill09120
#print axioms EdenSeven.Reprice.Bill09120.repaired
