import Q7TriTree08130
import Q7SRaw0813

namespace EdenSeven.Reprice.Bill08130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08130 EdenSeven.Reprice.V0813
theorem repaired : repairs 8 flagL payL payR c0813 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill08130
#print axioms EdenSeven.Reprice.Bill08130.repaired
