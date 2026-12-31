import Q7TriTree10320
import Q7SRaw1032

namespace EdenSeven.Reprice.Bill10320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10320 EdenSeven.Reprice.V1032
theorem repaired : repairs 10 flagL payL payR c1032 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill10320
#print axioms EdenSeven.Reprice.Bill10320.repaired
