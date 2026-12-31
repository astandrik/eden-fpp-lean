import Q7TriTree15020
import Q7SRaw1502

namespace EdenSeven.Reprice.Bill15020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15020 EdenSeven.Reprice.V1502
theorem repaired : repairs 15 flagL payL payR c1502 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill15020
#print axioms EdenSeven.Reprice.Bill15020.repaired
