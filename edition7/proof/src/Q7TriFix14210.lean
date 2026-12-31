import Q7TriTree14210
import Q7SRaw1421

namespace EdenSeven.Reprice.Bill14210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14210 EdenSeven.Reprice.V1421
theorem repaired : repairs 14 flagL payL payR c1421 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill14210
#print axioms EdenSeven.Reprice.Bill14210.repaired
