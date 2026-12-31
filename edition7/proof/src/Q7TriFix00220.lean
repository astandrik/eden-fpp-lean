import Q7TriTree00220
import Q7SRaw0022

namespace EdenSeven.Reprice.Bill00220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00220 EdenSeven.Reprice.V0022
theorem repaired : repairs 0 flagL payL payR c0022 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill00220
#print axioms EdenSeven.Reprice.Bill00220.repaired
