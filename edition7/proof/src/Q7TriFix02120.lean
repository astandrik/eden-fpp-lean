import Q7TriTree02120
import Q7SRaw0212

namespace EdenSeven.Reprice.Bill02120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02120 EdenSeven.Reprice.V0212
theorem repaired : repairs 2 flagL payL payR c0212 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill02120
#print axioms EdenSeven.Reprice.Bill02120.repaired
