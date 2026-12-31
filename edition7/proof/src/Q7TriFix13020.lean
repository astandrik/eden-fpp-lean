import Q7TriTree13020
import Q7SRaw1302

namespace EdenSeven.Reprice.Bill13020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13020 EdenSeven.Reprice.V1302
theorem repaired : repairs 13 flagL payL payR c1302 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill13020
#print axioms EdenSeven.Reprice.Bill13020.repaired
