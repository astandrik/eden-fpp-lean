import Q7TriTree12030
import Q7SRaw1203

namespace EdenSeven.Reprice.Bill12030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12030 EdenSeven.Reprice.V1203
theorem repaired : repairs 12 flagL payL payR c1203 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill12030
#print axioms EdenSeven.Reprice.Bill12030.repaired
