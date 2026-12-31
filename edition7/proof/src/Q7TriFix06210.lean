import Q7TriTree06210
import Q7SRaw0621

namespace EdenSeven.Reprice.Bill06210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06210 EdenSeven.Reprice.V0621
theorem repaired : repairs 6 flagL payL payR c0621 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill06210
#print axioms EdenSeven.Reprice.Bill06210.repaired
