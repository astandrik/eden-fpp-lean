import Q7TriTree06200
import Q7SRaw0620

namespace EdenSeven.Reprice.Bill06200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06200 EdenSeven.Reprice.V0620
theorem repaired : repairs 6 flagL payL payR c0620 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill06200
#print axioms EdenSeven.Reprice.Bill06200.repaired
