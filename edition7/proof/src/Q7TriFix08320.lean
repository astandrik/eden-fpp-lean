import Q7TriTree08320
import Q7SRaw0832

namespace EdenSeven.Reprice.Bill08320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08320 EdenSeven.Reprice.V0832
theorem repaired : repairs 8 flagL payL payR c0832 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill08320
#print axioms EdenSeven.Reprice.Bill08320.repaired
