import Q7TriTree09330
import Q7SRaw0933

namespace EdenSeven.Reprice.Bill09330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09330 EdenSeven.Reprice.V0933
theorem repaired : repairs 9 flagL payL payR c0933 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill09330
#print axioms EdenSeven.Reprice.Bill09330.repaired
