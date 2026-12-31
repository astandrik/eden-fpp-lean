import Q7TriTree10100
import Q7SRaw1010

namespace EdenSeven.Reprice.Bill10100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10100 EdenSeven.Reprice.V1010
theorem repaired : repairs 10 flagL payL payR c1010 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill10100
#print axioms EdenSeven.Reprice.Bill10100.repaired
