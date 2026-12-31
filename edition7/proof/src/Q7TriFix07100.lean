import Q7TriTree07100
import Q7SRaw0710

namespace EdenSeven.Reprice.Bill07100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07100 EdenSeven.Reprice.V0710
theorem repaired : repairs 7 flagL payL payR c0710 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill07100
#print axioms EdenSeven.Reprice.Bill07100.repaired
