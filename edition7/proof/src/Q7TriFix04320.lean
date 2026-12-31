import Q7TriTree04320
import Q7SRaw0432

namespace EdenSeven.Reprice.Bill04320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04320 EdenSeven.Reprice.V0432
theorem repaired : repairs 4 flagL payL payR c0432 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill04320
#print axioms EdenSeven.Reprice.Bill04320.repaired
