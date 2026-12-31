import Q7TriTree10000
import Q7SRaw1000

namespace EdenSeven.Reprice.Bill10000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10000 EdenSeven.Reprice.V1000
theorem repaired : repairs 10 flagL payL payR c1000 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill10000
#print axioms EdenSeven.Reprice.Bill10000.repaired
