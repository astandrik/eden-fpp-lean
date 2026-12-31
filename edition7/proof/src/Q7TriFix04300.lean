import Q7TriTree04300
import Q7SRaw0430

namespace EdenSeven.Reprice.Bill04300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04300 EdenSeven.Reprice.V0430
theorem repaired : repairs 4 flagL payL payR c0430 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill04300
#print axioms EdenSeven.Reprice.Bill04300.repaired
