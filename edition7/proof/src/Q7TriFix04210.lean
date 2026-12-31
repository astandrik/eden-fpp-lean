import Q7TriTree04210
import Q7SRaw0421

namespace EdenSeven.Reprice.Bill04210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04210 EdenSeven.Reprice.V0421
theorem repaired : repairs 4 flagL payL payR c0421 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill04210
#print axioms EdenSeven.Reprice.Bill04210.repaired
