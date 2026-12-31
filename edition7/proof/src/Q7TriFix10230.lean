import Q7TriTree10230
import Q7SRaw1023

namespace EdenSeven.Reprice.Bill10230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10230 EdenSeven.Reprice.V1023
theorem repaired : repairs 10 flagL payL payR c1023 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill10230
#print axioms EdenSeven.Reprice.Bill10230.repaired
