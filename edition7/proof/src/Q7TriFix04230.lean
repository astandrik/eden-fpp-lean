import Q7TriTree04230
import Q7SRaw0423

namespace EdenSeven.Reprice.Bill04230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04230 EdenSeven.Reprice.V0423
theorem repaired : repairs 4 flagL payL payR c0423 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill04230
#print axioms EdenSeven.Reprice.Bill04230.repaired
