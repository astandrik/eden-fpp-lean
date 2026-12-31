import Q7TriTree01100
import Q7SRaw0110

namespace EdenSeven.Reprice.Bill01100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01100 EdenSeven.Reprice.V0110
theorem repaired : repairs 1 flagL payL payR c0110 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill01100
#print axioms EdenSeven.Reprice.Bill01100.repaired
