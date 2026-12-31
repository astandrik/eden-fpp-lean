import Q7TriTree00110
import Q7SRaw0011

namespace EdenSeven.Reprice.Bill00110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00110 EdenSeven.Reprice.V0011
theorem repaired : repairs 0 flagL payL payR c0011 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill00110
#print axioms EdenSeven.Reprice.Bill00110.repaired
