import Q7TriTree13030
import Q7SRaw1303

namespace EdenSeven.Reprice.Bill13030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13030 EdenSeven.Reprice.V1303
theorem repaired : repairs 13 flagL payL payR c1303 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill13030
#print axioms EdenSeven.Reprice.Bill13030.repaired
