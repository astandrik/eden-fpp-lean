import Q7TriTree08310
import Q7SRaw0831

namespace EdenSeven.Reprice.Bill08310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08310 EdenSeven.Reprice.V0831
theorem repaired : repairs 8 flagL payL payR c0831 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill08310
#print axioms EdenSeven.Reprice.Bill08310.repaired
