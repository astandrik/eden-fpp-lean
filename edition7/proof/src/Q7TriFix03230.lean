import Q7TriTree03230
import Q7SRaw0323

namespace EdenSeven.Reprice.Bill03230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03230 EdenSeven.Reprice.V0323
theorem repaired : repairs 3 flagL payL payR c0323 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill03230
#print axioms EdenSeven.Reprice.Bill03230.repaired
