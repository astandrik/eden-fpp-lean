import Q7TriTree08110
import Q7SRaw0811

namespace EdenSeven.Reprice.Bill08110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08110 EdenSeven.Reprice.V0811
theorem repaired : repairs 8 flagL payL payR c0811 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill08110
#print axioms EdenSeven.Reprice.Bill08110.repaired
