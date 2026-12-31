import Q7TriTree16030
import Q7SRaw1603

namespace EdenSeven.Reprice.Bill16030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R16030 EdenSeven.Reprice.V1603
theorem repaired : repairs 16 flagL payL payR c1603 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill16030
#print axioms EdenSeven.Reprice.Bill16030.repaired
