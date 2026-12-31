import Q7TriTree13000
import Q7SRaw1300

namespace EdenSeven.Reprice.Bill13000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13000 EdenSeven.Reprice.V1300
theorem repaired : repairs 13 flagL payL payR c1300 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill13000
#print axioms EdenSeven.Reprice.Bill13000.repaired
