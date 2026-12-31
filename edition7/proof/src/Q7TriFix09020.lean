import Q7TriTree09020
import Q7SRaw0902

namespace EdenSeven.Reprice.Bill09020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09020 EdenSeven.Reprice.V0902
theorem repaired : repairs 9 flagL payL payR c0902 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill09020
#print axioms EdenSeven.Reprice.Bill09020.repaired
