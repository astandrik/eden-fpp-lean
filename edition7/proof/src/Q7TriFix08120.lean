import Q7TriTree08120
import Q7SRaw0812

namespace EdenSeven.Reprice.Bill08120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08120 EdenSeven.Reprice.V0812
theorem repaired : repairs 8 flagL payL payR c0812 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill08120
#print axioms EdenSeven.Reprice.Bill08120.repaired
