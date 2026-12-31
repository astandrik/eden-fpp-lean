import Q7TriTree09010
import Q7SRaw0901

namespace EdenSeven.Reprice.Bill09010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09010 EdenSeven.Reprice.V0901
theorem repaired : repairs 9 flagL payL payR c0901 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill09010
#print axioms EdenSeven.Reprice.Bill09010.repaired
