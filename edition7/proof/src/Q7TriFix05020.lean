import Q7TriTree05020
import Q7SRaw0502

namespace EdenSeven.Reprice.Bill05020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05020 EdenSeven.Reprice.V0502
theorem repaired : repairs 5 flagL payL payR c0502 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill05020
#print axioms EdenSeven.Reprice.Bill05020.repaired
