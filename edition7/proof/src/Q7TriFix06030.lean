import Q7TriTree06030
import Q7SRaw0603

namespace EdenSeven.Reprice.Bill06030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06030 EdenSeven.Reprice.V0603
theorem repaired : repairs 6 flagL payL payR c0603 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill06030
#print axioms EdenSeven.Reprice.Bill06030.repaired
