import Q7TriTree12200
import Q7SRaw1220

namespace EdenSeven.Reprice.Bill12200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12200 EdenSeven.Reprice.V1220
theorem repaired : repairs 12 flagL payL payR c1220 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill12200
#print axioms EdenSeven.Reprice.Bill12200.repaired
