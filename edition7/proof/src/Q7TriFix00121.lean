import Q7TriTree00121
import Q7SRaw0012

namespace EdenSeven.Reprice.Bill00121
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00121 EdenSeven.Reprice.V0012
theorem repaired : repairs 0 flagL payL payR c0012 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill00121
#print axioms EdenSeven.Reprice.Bill00121.repaired
