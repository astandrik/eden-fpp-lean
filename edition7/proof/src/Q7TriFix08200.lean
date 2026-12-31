import Q7TriTree08200
import Q7SRaw0820

namespace EdenSeven.Reprice.Bill08200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08200 EdenSeven.Reprice.V0820
theorem repaired : repairs 8 flagL payL payR c0820 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill08200
#print axioms EdenSeven.Reprice.Bill08200.repaired
