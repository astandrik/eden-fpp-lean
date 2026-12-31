import Q7TriTree14310
import Q7SRaw1431

namespace EdenSeven.Reprice.Bill14310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14310 EdenSeven.Reprice.V1431
theorem repaired : repairs 14 flagL payL payR c1431 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill14310
#print axioms EdenSeven.Reprice.Bill14310.repaired
