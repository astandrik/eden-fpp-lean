import Q7TriTree06300
import Q7SRaw0630

namespace EdenSeven.Reprice.Bill06300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06300 EdenSeven.Reprice.V0630
theorem repaired : repairs 6 flagL payL payR c0630 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill06300
#print axioms EdenSeven.Reprice.Bill06300.repaired
