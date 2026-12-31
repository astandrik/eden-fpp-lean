import Q7TriTree13230
import Q7SRaw1323

namespace EdenSeven.Reprice.Bill13230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13230 EdenSeven.Reprice.V1323
theorem repaired : repairs 13 flagL payL payR c1323 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill13230
#print axioms EdenSeven.Reprice.Bill13230.repaired
