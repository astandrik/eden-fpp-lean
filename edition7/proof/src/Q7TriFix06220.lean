import Q7TriTree06220
import Q7SRaw0622

namespace EdenSeven.Reprice.Bill06220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06220 EdenSeven.Reprice.V0622
theorem repaired : repairs 6 flagL payL payR c0622 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill06220
#print axioms EdenSeven.Reprice.Bill06220.repaired
