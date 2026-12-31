import Q7TriTree07030
import Q7SRaw0703

namespace EdenSeven.Reprice.Bill07030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07030 EdenSeven.Reprice.V0703
theorem repaired : repairs 7 flagL payL payR c0703 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill07030
#print axioms EdenSeven.Reprice.Bill07030.repaired
