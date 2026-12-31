import Q7TriTree09200
import Q7SRaw0920

namespace EdenSeven.Reprice.Bill09200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09200 EdenSeven.Reprice.V0920
theorem repaired : repairs 9 flagL payL payR c0920 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill09200
#print axioms EdenSeven.Reprice.Bill09200.repaired
