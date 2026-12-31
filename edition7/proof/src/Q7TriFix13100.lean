import Q7TriTree13100
import Q7SRaw1310

namespace EdenSeven.Reprice.Bill13100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13100 EdenSeven.Reprice.V1310
theorem repaired : repairs 13 flagL payL payR c1310 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill13100
#print axioms EdenSeven.Reprice.Bill13100.repaired
