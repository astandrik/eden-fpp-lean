import Q7TriTree08000
import Q7SRaw0800

namespace EdenSeven.Reprice.Bill08000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08000 EdenSeven.Reprice.V0800
theorem repaired : repairs 8 flagL payL payR c0800 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill08000
#print axioms EdenSeven.Reprice.Bill08000.repaired
