import Q7TriTree07130
import Q7SRaw0713

namespace EdenSeven.Reprice.Bill07130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07130 EdenSeven.Reprice.V0713
theorem repaired : repairs 7 flagL payL payR c0713 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill07130
#print axioms EdenSeven.Reprice.Bill07130.repaired
