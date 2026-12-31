import Q7TriTree12100
import Q7SRaw1210

namespace EdenSeven.Reprice.Bill12100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12100 EdenSeven.Reprice.V1210
theorem repaired : repairs 12 flagL payL payR c1210 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill12100
#print axioms EdenSeven.Reprice.Bill12100.repaired
