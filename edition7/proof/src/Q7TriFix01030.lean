import Q7TriTree01030
import Q7SRaw0103

namespace EdenSeven.Reprice.Bill01030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01030 EdenSeven.Reprice.V0103
theorem repaired : repairs 1 flagL payL payR c0103 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill01030
#print axioms EdenSeven.Reprice.Bill01030.repaired
