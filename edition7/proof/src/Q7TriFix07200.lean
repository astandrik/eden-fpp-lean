import Q7TriTree07200
import Q7SRaw0720

namespace EdenSeven.Reprice.Bill07200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07200 EdenSeven.Reprice.V0720
theorem repaired : repairs 7 flagL payL payR c0720 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill07200
#print axioms EdenSeven.Reprice.Bill07200.repaired
