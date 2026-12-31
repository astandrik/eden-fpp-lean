import Q7TriTree01200
import Q7SRaw0120

namespace EdenSeven.Reprice.Bill01200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01200 EdenSeven.Reprice.V0120
theorem repaired : repairs 1 flagL payL payR c0120 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill01200
#print axioms EdenSeven.Reprice.Bill01200.repaired
