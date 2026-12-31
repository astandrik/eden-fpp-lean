import Q7TriTree08300
import Q7SRaw0830

namespace EdenSeven.Reprice.Bill08300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08300 EdenSeven.Reprice.V0830
theorem repaired : repairs 8 flagL payL payR c0830 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill08300
#print axioms EdenSeven.Reprice.Bill08300.repaired
