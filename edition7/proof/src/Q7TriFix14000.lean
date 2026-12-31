import Q7TriTree14000
import Q7SRaw1400

namespace EdenSeven.Reprice.Bill14000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14000 EdenSeven.Reprice.V1400
theorem repaired : repairs 14 flagL payL payR c1400 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill14000
#print axioms EdenSeven.Reprice.Bill14000.repaired
