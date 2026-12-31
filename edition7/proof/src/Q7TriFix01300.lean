import Q7TriTree01300
import Q7SRaw0130

namespace EdenSeven.Reprice.Bill01300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01300 EdenSeven.Reprice.V0130
theorem repaired : repairs 1 flagL payL payR c0130 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill01300
#print axioms EdenSeven.Reprice.Bill01300.repaired
