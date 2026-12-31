import Q7TriTree10300
import Q7SRaw1030

namespace EdenSeven.Reprice.Bill10300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10300 EdenSeven.Reprice.V1030
theorem repaired : repairs 10 flagL payL payR c1030 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill10300
#print axioms EdenSeven.Reprice.Bill10300.repaired
