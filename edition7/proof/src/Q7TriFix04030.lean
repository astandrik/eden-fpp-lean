import Q7TriTree04030
import Q7SRaw0403

namespace EdenSeven.Reprice.Bill04030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04030 EdenSeven.Reprice.V0403
theorem repaired : repairs 4 flagL payL payR c0403 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill04030
#print axioms EdenSeven.Reprice.Bill04030.repaired
