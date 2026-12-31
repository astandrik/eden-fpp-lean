import Q7TriTree10310
import Q7SRaw1031

namespace EdenSeven.Reprice.Bill10310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10310 EdenSeven.Reprice.V1031
theorem repaired : repairs 10 flagL payL payR c1031 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill10310
#print axioms EdenSeven.Reprice.Bill10310.repaired
