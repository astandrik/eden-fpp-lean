import Q7TriTree10030
import Q7SRaw1003

namespace EdenSeven.Reprice.Bill10030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10030 EdenSeven.Reprice.V1003
theorem repaired : repairs 10 flagL payL payR c1003 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill10030
#print axioms EdenSeven.Reprice.Bill10030.repaired
