import Q7TriTree06230
import Q7SRaw0623

namespace EdenSeven.Reprice.Bill06230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06230 EdenSeven.Reprice.V0623
theorem repaired : repairs 6 flagL payL payR c0623 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill06230
#print axioms EdenSeven.Reprice.Bill06230.repaired
