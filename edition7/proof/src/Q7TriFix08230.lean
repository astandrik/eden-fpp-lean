import Q7TriTree08230
import Q7SRaw0823

namespace EdenSeven.Reprice.Bill08230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08230 EdenSeven.Reprice.V0823
theorem repaired : repairs 8 flagL payL payR c0823 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill08230
#print axioms EdenSeven.Reprice.Bill08230.repaired
