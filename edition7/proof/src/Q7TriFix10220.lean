import Q7TriTree10220
import Q7SRaw1022

namespace EdenSeven.Reprice.Bill10220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10220 EdenSeven.Reprice.V1022
theorem repaired : repairs 10 flagL payL payR c1022 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill10220
#print axioms EdenSeven.Reprice.Bill10220.repaired
