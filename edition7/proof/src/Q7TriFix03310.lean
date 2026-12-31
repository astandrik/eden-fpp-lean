import Q7TriTree03310
import Q7SRaw0331

namespace EdenSeven.Reprice.Bill03310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03310 EdenSeven.Reprice.V0331
theorem repaired : repairs 3 flagL payL payR c0331 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill03310
#print axioms EdenSeven.Reprice.Bill03310.repaired
