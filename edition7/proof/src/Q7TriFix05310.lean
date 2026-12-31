import Q7TriTree05310
import Q7SRaw0531

namespace EdenSeven.Reprice.Bill05310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05310 EdenSeven.Reprice.V0531
theorem repaired : repairs 5 flagL payL payR c0531 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill05310
#print axioms EdenSeven.Reprice.Bill05310.repaired
