import Q7TriTree08020
import Q7SRaw0802

namespace EdenSeven.Reprice.Bill08020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08020 EdenSeven.Reprice.V0802
theorem repaired : repairs 8 flagL payL payR c0802 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill08020
#print axioms EdenSeven.Reprice.Bill08020.repaired
