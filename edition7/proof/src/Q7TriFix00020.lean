import Q7TriTree00020
import Q7SRaw0002

namespace EdenSeven.Reprice.Bill00020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00020 EdenSeven.Reprice.V0002
theorem repaired : repairs 0 flagL payL payR c0002 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill00020
#print axioms EdenSeven.Reprice.Bill00020.repaired
