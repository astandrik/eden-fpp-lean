import Q7TriTree11030
import Q7SRaw1103

namespace EdenSeven.Reprice.Bill11030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11030 EdenSeven.Reprice.V1103
theorem repaired : repairs 11 flagL payL payR c1103 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill11030
#print axioms EdenSeven.Reprice.Bill11030.repaired
