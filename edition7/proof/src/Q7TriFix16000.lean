import Q7TriTree16000
import Q7SRaw1600

namespace EdenSeven.Reprice.Bill16000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R16000 EdenSeven.Reprice.V1600
theorem repaired : repairs 16 flagL payL payR c1600 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill16000
#print axioms EdenSeven.Reprice.Bill16000.repaired
