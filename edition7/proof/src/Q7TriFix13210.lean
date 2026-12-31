import Q7TriTree13210
import Q7SRaw1321

namespace EdenSeven.Reprice.Bill13210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13210 EdenSeven.Reprice.V1321
theorem repaired : repairs 13 flagL payL payR c1321 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill13210
#print axioms EdenSeven.Reprice.Bill13210.repaired
