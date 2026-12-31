import Q7TriTree10120
import Q7SRaw1012

namespace EdenSeven.Reprice.Bill10120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10120 EdenSeven.Reprice.V1012
theorem repaired : repairs 10 flagL payL payR c1012 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill10120
#print axioms EdenSeven.Reprice.Bill10120.repaired
