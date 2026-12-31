import Q7TriTree01130
import Q7SRaw0113

namespace EdenSeven.Reprice.Bill01130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01130 EdenSeven.Reprice.V0113
theorem repaired : repairs 1 flagL payL payR c0113 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill01130
#print axioms EdenSeven.Reprice.Bill01130.repaired
