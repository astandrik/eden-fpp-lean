import Q7TriTree03000
import Q7SRaw0300

namespace EdenSeven.Reprice.Bill03000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03000 EdenSeven.Reprice.V0300
theorem repaired : repairs 3 flagL payL payR c0300 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill03000
#print axioms EdenSeven.Reprice.Bill03000.repaired
