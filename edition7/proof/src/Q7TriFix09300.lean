import Q7TriTree09300
import Q7SRaw0930

namespace EdenSeven.Reprice.Bill09300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09300 EdenSeven.Reprice.V0930
theorem repaired : repairs 9 flagL payL payR c0930 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill09300
#print axioms EdenSeven.Reprice.Bill09300.repaired
