import Q7TriTree05010
import Q7SRaw0501

namespace EdenSeven.Reprice.Bill05010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05010 EdenSeven.Reprice.V0501
theorem repaired : repairs 5 flagL payL payR c0501 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill05010
#print axioms EdenSeven.Reprice.Bill05010.repaired
