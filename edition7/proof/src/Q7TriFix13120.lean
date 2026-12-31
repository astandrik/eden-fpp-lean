import Q7TriTree13120
import Q7SRaw1312

namespace EdenSeven.Reprice.Bill13120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13120 EdenSeven.Reprice.V1312
theorem repaired : repairs 13 flagL payL payR c1312 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill13120
#print axioms EdenSeven.Reprice.Bill13120.repaired
