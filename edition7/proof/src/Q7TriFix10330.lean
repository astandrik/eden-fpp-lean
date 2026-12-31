import Q7TriTree10330
import Q7SRaw1033

namespace EdenSeven.Reprice.Bill10330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10330 EdenSeven.Reprice.V1033
theorem repaired : repairs 10 flagL payL payR c1033 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill10330
#print axioms EdenSeven.Reprice.Bill10330.repaired
