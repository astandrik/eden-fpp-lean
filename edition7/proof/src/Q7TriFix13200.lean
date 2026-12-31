import Q7TriTree13200
import Q7SRaw1320

namespace EdenSeven.Reprice.Bill13200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13200 EdenSeven.Reprice.V1320
theorem repaired : repairs 13 flagL payL payR c1320 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill13200
#print axioms EdenSeven.Reprice.Bill13200.repaired
