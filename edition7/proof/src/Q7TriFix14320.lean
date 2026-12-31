import Q7TriTree14320
import Q7SRaw1432

namespace EdenSeven.Reprice.Bill14320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14320 EdenSeven.Reprice.V1432
theorem repaired : repairs 14 flagL payL payR c1432 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill14320
#print axioms EdenSeven.Reprice.Bill14320.repaired
