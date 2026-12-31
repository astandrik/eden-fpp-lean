import Q7TriTree10130
import Q7SRaw1013

namespace EdenSeven.Reprice.Bill10130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10130 EdenSeven.Reprice.V1013
theorem repaired : repairs 10 flagL payL payR c1013 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill10130
#print axioms EdenSeven.Reprice.Bill10130.repaired
