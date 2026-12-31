import Q7TriTree09230
import Q7SRaw0923

namespace EdenSeven.Reprice.Bill09230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09230 EdenSeven.Reprice.V0923
theorem repaired : repairs 9 flagL payL payR c0923 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill09230
#print axioms EdenSeven.Reprice.Bill09230.repaired
