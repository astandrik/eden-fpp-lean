import Q7TriTree04130
import Q7SRaw0413

namespace EdenSeven.Reprice.Bill04130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04130 EdenSeven.Reprice.V0413
theorem repaired : repairs 4 flagL payL payR c0413 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill04130
#print axioms EdenSeven.Reprice.Bill04130.repaired
