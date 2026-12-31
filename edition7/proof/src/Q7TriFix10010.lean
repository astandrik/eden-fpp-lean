import Q7TriTree10010
import Q7SRaw1001

namespace EdenSeven.Reprice.Bill10010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10010 EdenSeven.Reprice.V1001
theorem repaired : repairs 10 flagL payL payR c1001 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill10010
#print axioms EdenSeven.Reprice.Bill10010.repaired
