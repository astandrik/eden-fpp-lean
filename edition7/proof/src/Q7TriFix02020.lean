import Q7TriTree02020
import Q7SRaw0202

namespace EdenSeven.Reprice.Bill02020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02020 EdenSeven.Reprice.V0202
theorem repaired : repairs 2 flagL payL payR c0202 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill02020
#print axioms EdenSeven.Reprice.Bill02020.repaired
