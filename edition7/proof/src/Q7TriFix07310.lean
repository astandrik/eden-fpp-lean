import Q7TriTree07310
import Q7SRaw0731

namespace EdenSeven.Reprice.Bill07310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07310 EdenSeven.Reprice.V0731
theorem repaired : repairs 7 flagL payL payR c0731 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill07310
#print axioms EdenSeven.Reprice.Bill07310.repaired
