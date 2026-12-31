import Q7TriTree04120
import Q7SRaw0412

namespace EdenSeven.Reprice.Bill04120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04120 EdenSeven.Reprice.V0412
theorem repaired : repairs 4 flagL payL payR c0412 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill04120
#print axioms EdenSeven.Reprice.Bill04120.repaired
