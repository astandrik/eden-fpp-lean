import Q7TriTree15210
import Q7SRaw1521

namespace EdenSeven.Reprice.Bill15210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15210 EdenSeven.Reprice.V1521
theorem repaired : repairs 15 flagL payL payR c1521 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill15210
#print axioms EdenSeven.Reprice.Bill15210.repaired
