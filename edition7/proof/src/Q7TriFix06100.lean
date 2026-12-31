import Q7TriTree06100
import Q7SRaw0610

namespace EdenSeven.Reprice.Bill06100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06100 EdenSeven.Reprice.V0610
theorem repaired : repairs 6 flagL payL payR c0610 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill06100
#print axioms EdenSeven.Reprice.Bill06100.repaired
