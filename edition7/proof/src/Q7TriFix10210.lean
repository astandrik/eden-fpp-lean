import Q7TriTree10210
import Q7SRaw1021

namespace EdenSeven.Reprice.Bill10210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10210 EdenSeven.Reprice.V1021
theorem repaired : repairs 10 flagL payL payR c1021 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill10210
#print axioms EdenSeven.Reprice.Bill10210.repaired
