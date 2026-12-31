import Q7TriTree06310
import Q7SRaw0631

namespace EdenSeven.Reprice.Bill06310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06310 EdenSeven.Reprice.V0631
theorem repaired : repairs 6 flagL payL payR c0631 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill06310
#print axioms EdenSeven.Reprice.Bill06310.repaired
