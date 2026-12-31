import Q7TriTree09100
import Q7SRaw0910

namespace EdenSeven.Reprice.Bill09100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09100 EdenSeven.Reprice.V0910
theorem repaired : repairs 9 flagL payL payR c0910 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill09100
#print axioms EdenSeven.Reprice.Bill09100.repaired
