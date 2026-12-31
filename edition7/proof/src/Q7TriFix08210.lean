import Q7TriTree08210
import Q7SRaw0821

namespace EdenSeven.Reprice.Bill08210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08210 EdenSeven.Reprice.V0821
theorem repaired : repairs 8 flagL payL payR c0821 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill08210
#print axioms EdenSeven.Reprice.Bill08210.repaired
