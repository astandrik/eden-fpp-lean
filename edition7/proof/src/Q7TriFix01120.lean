import Q7TriTree01120
import Q7SRaw0112

namespace EdenSeven.Reprice.Bill01120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01120 EdenSeven.Reprice.V0112
theorem repaired : repairs 1 flagL payL payR c0112 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill01120
#print axioms EdenSeven.Reprice.Bill01120.repaired
