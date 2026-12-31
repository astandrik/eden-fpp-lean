import Q7TriTree01210
import Q7SRaw0121

namespace EdenSeven.Reprice.Bill01210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01210 EdenSeven.Reprice.V0121
theorem repaired : repairs 1 flagL payL payR c0121 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill01210
#print axioms EdenSeven.Reprice.Bill01210.repaired
