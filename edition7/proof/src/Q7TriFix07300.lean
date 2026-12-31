import Q7TriTree07300
import Q7SRaw0730

namespace EdenSeven.Reprice.Bill07300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07300 EdenSeven.Reprice.V0730
theorem repaired : repairs 7 flagL payL payR c0730 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill07300
#print axioms EdenSeven.Reprice.Bill07300.repaired
