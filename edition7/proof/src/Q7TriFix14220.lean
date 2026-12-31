import Q7TriTree14220
import Q7SRaw1422

namespace EdenSeven.Reprice.Bill14220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14220 EdenSeven.Reprice.V1422
theorem repaired : repairs 14 flagL payL payR c1422 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill14220
#print axioms EdenSeven.Reprice.Bill14220.repaired
