import Q7TriTree14010
import Q7SRaw1401

namespace EdenSeven.Reprice.Bill14010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14010 EdenSeven.Reprice.V1401
theorem repaired : repairs 14 flagL payL payR c1401 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill14010
#print axioms EdenSeven.Reprice.Bill14010.repaired
