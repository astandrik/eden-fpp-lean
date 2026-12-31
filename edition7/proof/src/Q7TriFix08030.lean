import Q7TriTree08030
import Q7SRaw0803

namespace EdenSeven.Reprice.Bill08030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08030 EdenSeven.Reprice.V0803
theorem repaired : repairs 8 flagL payL payR c0803 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill08030
#print axioms EdenSeven.Reprice.Bill08030.repaired
