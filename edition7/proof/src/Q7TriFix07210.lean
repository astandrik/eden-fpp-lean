import Q7TriTree07210
import Q7SRaw0721

namespace EdenSeven.Reprice.Bill07210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07210 EdenSeven.Reprice.V0721
theorem repaired : repairs 7 flagL payL payR c0721 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill07210
#print axioms EdenSeven.Reprice.Bill07210.repaired
