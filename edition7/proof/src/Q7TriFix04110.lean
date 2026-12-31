import Q7TriTree04110
import Q7SRaw0411

namespace EdenSeven.Reprice.Bill04110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04110 EdenSeven.Reprice.V0411
theorem repaired : repairs 4 flagL payL payR c0411 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill04110
#print axioms EdenSeven.Reprice.Bill04110.repaired
