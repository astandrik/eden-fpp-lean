import Q7TriTree03030
import Q7SRaw0303

namespace EdenSeven.Reprice.Bill03030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03030 EdenSeven.Reprice.V0303
theorem repaired : repairs 3 flagL payL payR c0303 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill03030
#print axioms EdenSeven.Reprice.Bill03030.repaired
