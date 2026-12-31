import Q7TriTree04000
import Q7SRaw0400

namespace EdenSeven.Reprice.Bill04000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04000 EdenSeven.Reprice.V0400
theorem repaired : repairs 4 flagL payL payR c0400 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill04000
#print axioms EdenSeven.Reprice.Bill04000.repaired
