import Q7TriTree08330
import Q7SRaw0833

namespace EdenSeven.Reprice.Bill08330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08330 EdenSeven.Reprice.V0833
theorem repaired : repairs 8 flagL payL payR c0833 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill08330
#print axioms EdenSeven.Reprice.Bill08330.repaired
