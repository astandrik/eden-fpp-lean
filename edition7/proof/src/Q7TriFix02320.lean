import Q7TriTree02320
import Q7SRaw0232

namespace EdenSeven.Reprice.Bill02320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02320 EdenSeven.Reprice.V0232
theorem repaired : repairs 2 flagL payL payR c0232 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill02320
#print axioms EdenSeven.Reprice.Bill02320.repaired
