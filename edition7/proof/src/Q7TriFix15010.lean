import Q7TriTree15010
import Q7SRaw1501

namespace EdenSeven.Reprice.Bill15010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15010 EdenSeven.Reprice.V1501
theorem repaired : repairs 15 flagL payL payR c1501 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill15010
#print axioms EdenSeven.Reprice.Bill15010.repaired
