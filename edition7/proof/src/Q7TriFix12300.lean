import Q7TriTree12300
import Q7SRaw1230

namespace EdenSeven.Reprice.Bill12300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12300 EdenSeven.Reprice.V1230
theorem repaired : repairs 12 flagL payL payR c1230 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill12300
#print axioms EdenSeven.Reprice.Bill12300.repaired
