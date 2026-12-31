import Q7TriTree04020
import Q7SRaw0402

namespace EdenSeven.Reprice.Bill04020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04020 EdenSeven.Reprice.V0402
theorem repaired : repairs 4 flagL payL payR c0402 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill04020
#print axioms EdenSeven.Reprice.Bill04020.repaired
