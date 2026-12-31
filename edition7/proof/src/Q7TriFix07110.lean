import Q7TriTree07110
import Q7SRaw0711

namespace EdenSeven.Reprice.Bill07110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07110 EdenSeven.Reprice.V0711
theorem repaired : repairs 7 flagL payL payR c0711 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill07110
#print axioms EdenSeven.Reprice.Bill07110.repaired
