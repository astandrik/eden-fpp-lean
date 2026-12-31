import Q7TriTree14120
import Q7SRaw1412

namespace EdenSeven.Reprice.Bill14120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14120 EdenSeven.Reprice.V1412
theorem repaired : repairs 14 flagL payL payR c1412 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill14120
#print axioms EdenSeven.Reprice.Bill14120.repaired
