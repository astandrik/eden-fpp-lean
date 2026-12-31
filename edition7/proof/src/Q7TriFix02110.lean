import Q7TriTree02110
import Q7SRaw0211

namespace EdenSeven.Reprice.Bill02110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02110 EdenSeven.Reprice.V0211
theorem repaired : repairs 2 flagL payL payR c0211 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill02110
#print axioms EdenSeven.Reprice.Bill02110.repaired
