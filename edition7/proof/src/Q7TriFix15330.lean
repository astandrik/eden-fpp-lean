import Q7TriTree15330
import Q7SRaw1533

namespace EdenSeven.Reprice.Bill15330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15330 EdenSeven.Reprice.V1533
theorem repaired : repairs 15 flagL payL payR c1533 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill15330
#print axioms EdenSeven.Reprice.Bill15330.repaired
