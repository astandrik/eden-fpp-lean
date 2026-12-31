import Q7TriTree02300
import Q7SRaw0230

namespace EdenSeven.Reprice.Bill02300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02300 EdenSeven.Reprice.V0230
theorem repaired : repairs 2 flagL payL payR c0230 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill02300
#print axioms EdenSeven.Reprice.Bill02300.repaired
