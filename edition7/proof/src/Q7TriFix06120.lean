import Q7TriTree06120
import Q7SRaw0612

namespace EdenSeven.Reprice.Bill06120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06120 EdenSeven.Reprice.V0612
theorem repaired : repairs 6 flagL payL payR c0612 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill06120
#print axioms EdenSeven.Reprice.Bill06120.repaired
