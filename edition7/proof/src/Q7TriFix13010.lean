import Q7TriTree13010
import Q7SRaw1301

namespace EdenSeven.Reprice.Bill13010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13010 EdenSeven.Reprice.V1301
theorem repaired : repairs 13 flagL payL payR c1301 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill13010
#print axioms EdenSeven.Reprice.Bill13010.repaired
