import Q7TriTree02200
import Q7SRaw0220

namespace EdenSeven.Reprice.Bill02200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02200 EdenSeven.Reprice.V0220
theorem repaired : repairs 2 flagL payL payR c0220 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill02200
#print axioms EdenSeven.Reprice.Bill02200.repaired
