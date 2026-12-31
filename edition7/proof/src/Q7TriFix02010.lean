import Q7TriTree02010
import Q7SRaw0201

namespace EdenSeven.Reprice.Bill02010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02010 EdenSeven.Reprice.V0201
theorem repaired : repairs 2 flagL payL payR c0201 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill02010
#print axioms EdenSeven.Reprice.Bill02010.repaired
