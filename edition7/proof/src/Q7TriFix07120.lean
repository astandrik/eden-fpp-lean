import Q7TriTree07120
import Q7SRaw0712

namespace EdenSeven.Reprice.Bill07120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07120 EdenSeven.Reprice.V0712
theorem repaired : repairs 7 flagL payL payR c0712 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill07120
#print axioms EdenSeven.Reprice.Bill07120.repaired
