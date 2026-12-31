import Q7TriTree15220
import Q7SRaw1522

namespace EdenSeven.Reprice.Bill15220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15220 EdenSeven.Reprice.V1522
theorem repaired : repairs 15 flagL payL payR c1522 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill15220
#print axioms EdenSeven.Reprice.Bill15220.repaired
