import Q7TriTree09130
import Q7SRaw0913

namespace EdenSeven.Reprice.Bill09130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09130 EdenSeven.Reprice.V0913
theorem repaired : repairs 9 flagL payL payR c0913 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill09130
#print axioms EdenSeven.Reprice.Bill09130.repaired
