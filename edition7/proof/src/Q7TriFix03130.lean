import Q7TriTree03130
import Q7SRaw0313

namespace EdenSeven.Reprice.Bill03130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03130 EdenSeven.Reprice.V0313
theorem repaired : repairs 3 flagL payL payR c0313 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill03130
#print axioms EdenSeven.Reprice.Bill03130.repaired
