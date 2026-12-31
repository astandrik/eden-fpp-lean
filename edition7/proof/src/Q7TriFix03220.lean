import Q7TriTree03220
import Q7SRaw0322

namespace EdenSeven.Reprice.Bill03220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03220 EdenSeven.Reprice.V0322
theorem repaired : repairs 3 flagL payL payR c0322 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill03220
#print axioms EdenSeven.Reprice.Bill03220.repaired
