import Q7TriTree14130
import Q7SRaw1413

namespace EdenSeven.Reprice.Bill14130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14130 EdenSeven.Reprice.V1413
theorem repaired : repairs 14 flagL payL payR c1413 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill14130
#print axioms EdenSeven.Reprice.Bill14130.repaired
