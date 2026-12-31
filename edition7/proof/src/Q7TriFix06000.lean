import Q7TriTree06000
import Q7SRaw0600

namespace EdenSeven.Reprice.Bill06000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06000 EdenSeven.Reprice.V0600
theorem repaired : repairs 6 flagL payL payR c0600 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill06000
#print axioms EdenSeven.Reprice.Bill06000.repaired
