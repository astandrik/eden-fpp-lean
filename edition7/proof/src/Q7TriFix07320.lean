import Q7TriTree07320
import Q7SRaw0732

namespace EdenSeven.Reprice.Bill07320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07320 EdenSeven.Reprice.V0732
theorem repaired : repairs 7 flagL payL payR c0732 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill07320
#print axioms EdenSeven.Reprice.Bill07320.repaired
