import Q7TriTree01000
import Q7SRaw0100

namespace EdenSeven.Reprice.Bill01000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01000 EdenSeven.Reprice.V0100
theorem repaired : repairs 1 flagL payL payR c0100 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill01000
#print axioms EdenSeven.Reprice.Bill01000.repaired
