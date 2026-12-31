import Q7TriTree10020
import Q7SRaw1002

namespace EdenSeven.Reprice.Bill10020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10020 EdenSeven.Reprice.V1002
theorem repaired : repairs 10 flagL payL payR c1002 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill10020
#print axioms EdenSeven.Reprice.Bill10020.repaired
