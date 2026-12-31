import Q7TriTree03300
import Q7SRaw0330

namespace EdenSeven.Reprice.Bill03300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03300 EdenSeven.Reprice.V0330
theorem repaired : repairs 3 flagL payL payR c0330 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill03300
#print axioms EdenSeven.Reprice.Bill03300.repaired
