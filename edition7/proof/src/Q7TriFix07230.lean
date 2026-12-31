import Q7TriTree07230
import Q7SRaw0723

namespace EdenSeven.Reprice.Bill07230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07230 EdenSeven.Reprice.V0723
theorem repaired : repairs 7 flagL payL payR c0723 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill07230
#print axioms EdenSeven.Reprice.Bill07230.repaired
