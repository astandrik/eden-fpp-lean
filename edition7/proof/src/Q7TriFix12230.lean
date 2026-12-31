import Q7TriTree12230
import Q7SRaw1223

namespace EdenSeven.Reprice.Bill12230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12230 EdenSeven.Reprice.V1223
theorem repaired : repairs 12 flagL payL payR c1223 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill12230
#print axioms EdenSeven.Reprice.Bill12230.repaired
