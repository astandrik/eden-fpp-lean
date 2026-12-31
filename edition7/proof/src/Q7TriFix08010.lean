import Q7TriTree08010
import Q7SRaw0801

namespace EdenSeven.Reprice.Bill08010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08010 EdenSeven.Reprice.V0801
theorem repaired : repairs 8 flagL payL payR c0801 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill08010
#print axioms EdenSeven.Reprice.Bill08010.repaired
