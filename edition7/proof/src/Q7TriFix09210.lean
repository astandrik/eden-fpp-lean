import Q7TriTree09210
import Q7SRaw0921

namespace EdenSeven.Reprice.Bill09210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09210 EdenSeven.Reprice.V0921
theorem repaired : repairs 9 flagL payL payR c0921 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill09210
#print axioms EdenSeven.Reprice.Bill09210.repaired
