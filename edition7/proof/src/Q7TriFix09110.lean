import Q7TriTree09110
import Q7SRaw0911

namespace EdenSeven.Reprice.Bill09110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09110 EdenSeven.Reprice.V0911
theorem repaired : repairs 9 flagL payL payR c0911 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill09110
#print axioms EdenSeven.Reprice.Bill09110.repaired
