import Q7TriTree00010
import Q7SRaw0001

namespace EdenSeven.Reprice.Bill00010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00010 EdenSeven.Reprice.V0001
theorem repaired : repairs 0 flagL payL payR c0001 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill00010
#print axioms EdenSeven.Reprice.Bill00010.repaired
