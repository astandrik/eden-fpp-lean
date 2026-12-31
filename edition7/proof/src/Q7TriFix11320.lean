import Q7TriTree11320
import Q7SRaw1132

namespace EdenSeven.Reprice.Bill11320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11320 EdenSeven.Reprice.V1132
theorem repaired : repairs 11 flagL payL payR c1132 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill11320
#print axioms EdenSeven.Reprice.Bill11320.repaired
