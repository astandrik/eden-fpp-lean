import Q7TriTree14230
import Q7SRaw1423

namespace EdenSeven.Reprice.Bill14230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14230 EdenSeven.Reprice.V1423
theorem repaired : repairs 14 flagL payL payR c1423 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill14230
#print axioms EdenSeven.Reprice.Bill14230.repaired
