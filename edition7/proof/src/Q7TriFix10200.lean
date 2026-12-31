import Q7TriTree10200
import Q7SRaw1020

namespace EdenSeven.Reprice.Bill10200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10200 EdenSeven.Reprice.V1020
theorem repaired : repairs 10 flagL payL payR c1020 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill10200
#print axioms EdenSeven.Reprice.Bill10200.repaired
