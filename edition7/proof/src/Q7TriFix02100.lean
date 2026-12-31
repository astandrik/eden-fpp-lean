import Q7TriTree02100
import Q7SRaw0210

namespace EdenSeven.Reprice.Bill02100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02100 EdenSeven.Reprice.V0210
theorem repaired : repairs 2 flagL payL payR c0210 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill02100
#print axioms EdenSeven.Reprice.Bill02100.repaired
