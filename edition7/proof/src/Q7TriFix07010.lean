import Q7TriTree07010
import Q7SRaw0701

namespace EdenSeven.Reprice.Bill07010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07010 EdenSeven.Reprice.V0701
theorem repaired : repairs 7 flagL payL payR c0701 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill07010
#print axioms EdenSeven.Reprice.Bill07010.repaired
