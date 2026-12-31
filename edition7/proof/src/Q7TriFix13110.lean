import Q7TriTree13110
import Q7SRaw1311

namespace EdenSeven.Reprice.Bill13110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13110 EdenSeven.Reprice.V1311
theorem repaired : repairs 13 flagL payL payR c1311 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill13110
#print axioms EdenSeven.Reprice.Bill13110.repaired
