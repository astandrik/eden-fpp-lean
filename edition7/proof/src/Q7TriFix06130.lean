import Q7TriTree06130
import Q7SRaw0613

namespace EdenSeven.Reprice.Bill06130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06130 EdenSeven.Reprice.V0613
theorem repaired : repairs 6 flagL payL payR c0613 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill06130
#print axioms EdenSeven.Reprice.Bill06130.repaired
