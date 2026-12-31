import Q7TriTree00030
import Q7SRaw0003

namespace EdenSeven.Reprice.Bill00030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00030 EdenSeven.Reprice.V0003
theorem repaired : repairs 0 flagL payL payR c0003 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill00030
#print axioms EdenSeven.Reprice.Bill00030.repaired
