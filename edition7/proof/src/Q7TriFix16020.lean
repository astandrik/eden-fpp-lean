import Q7TriTree16020
import Q7SRaw1602

namespace EdenSeven.Reprice.Bill16020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R16020 EdenSeven.Reprice.V1602
theorem repaired : repairs 16 flagL payL payR c1602 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill16020
#print axioms EdenSeven.Reprice.Bill16020.repaired
