import Q7TriTree06110
import Q7SRaw0611

namespace EdenSeven.Reprice.Bill06110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06110 EdenSeven.Reprice.V0611
theorem repaired : repairs 6 flagL payL payR c0611 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill06110
#print axioms EdenSeven.Reprice.Bill06110.repaired
