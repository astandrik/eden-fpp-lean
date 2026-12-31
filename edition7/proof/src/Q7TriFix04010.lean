import Q7TriTree04010
import Q7SRaw0401

namespace EdenSeven.Reprice.Bill04010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04010 EdenSeven.Reprice.V0401
theorem repaired : repairs 4 flagL payL payR c0401 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill04010
#print axioms EdenSeven.Reprice.Bill04010.repaired
