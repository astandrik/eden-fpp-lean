import Q7TriTree04200
import Q7SRaw0420

namespace EdenSeven.Reprice.Bill04200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04200 EdenSeven.Reprice.V0420
theorem repaired : repairs 4 flagL payL payR c0420 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill04200
#print axioms EdenSeven.Reprice.Bill04200.repaired
