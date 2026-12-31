import Q7TriTree15320
import Q7SRaw1532

namespace EdenSeven.Reprice.Bill15320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15320 EdenSeven.Reprice.V1532
theorem repaired : repairs 15 flagL payL payR c1532 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill15320
#print axioms EdenSeven.Reprice.Bill15320.repaired
