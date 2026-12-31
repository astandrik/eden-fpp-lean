import Q7TriTree02030
import Q7SRaw0203

namespace EdenSeven.Reprice.Bill02030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02030 EdenSeven.Reprice.V0203
theorem repaired : repairs 2 flagL payL payR c0203 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill02030
#print axioms EdenSeven.Reprice.Bill02030.repaired
