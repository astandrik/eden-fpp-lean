import Q7TriTree03010
import Q7SRaw0301

namespace EdenSeven.Reprice.Bill03010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03010 EdenSeven.Reprice.V0301
theorem repaired : repairs 3 flagL payL payR c0301 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill03010
#print axioms EdenSeven.Reprice.Bill03010.repaired
