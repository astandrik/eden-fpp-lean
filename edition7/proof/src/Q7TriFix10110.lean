import Q7TriTree10110
import Q7SRaw1011

namespace EdenSeven.Reprice.Bill10110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10110 EdenSeven.Reprice.V1011
theorem repaired : repairs 10 flagL payL payR c1011 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill10110
#print axioms EdenSeven.Reprice.Bill10110.repaired
