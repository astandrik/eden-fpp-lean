import Q7TriTree14200
import Q7SRaw1420

namespace EdenSeven.Reprice.Bill14200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14200 EdenSeven.Reprice.V1420
theorem repaired : repairs 14 flagL payL payR c1420 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill14200
#print axioms EdenSeven.Reprice.Bill14200.repaired
