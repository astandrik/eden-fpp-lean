import Q7TriTree09000
import Q7SRaw0900

namespace EdenSeven.Reprice.Bill09000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09000 EdenSeven.Reprice.V0900
theorem repaired : repairs 9 flagL payL payR c0900 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill09000
#print axioms EdenSeven.Reprice.Bill09000.repaired
