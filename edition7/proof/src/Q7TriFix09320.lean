import Q7TriTree09320
import Q7SRaw0932

namespace EdenSeven.Reprice.Bill09320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09320 EdenSeven.Reprice.V0932
theorem repaired : repairs 9 flagL payL payR c0932 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill09320
#print axioms EdenSeven.Reprice.Bill09320.repaired
