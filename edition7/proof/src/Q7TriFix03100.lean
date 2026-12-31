import Q7TriTree03100
import Q7SRaw0310

namespace EdenSeven.Reprice.Bill03100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03100 EdenSeven.Reprice.V0310
theorem repaired : repairs 3 flagL payL payR c0310 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill03100
#print axioms EdenSeven.Reprice.Bill03100.repaired
