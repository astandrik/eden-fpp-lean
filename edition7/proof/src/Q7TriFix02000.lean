import Q7TriTree02000
import Q7SRaw0200

namespace EdenSeven.Reprice.Bill02000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02000 EdenSeven.Reprice.V0200
theorem repaired : repairs 2 flagL payL payR c0200 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill02000
#print axioms EdenSeven.Reprice.Bill02000.repaired
