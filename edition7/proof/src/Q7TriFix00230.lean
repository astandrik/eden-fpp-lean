import Q7TriTree00230
import Q7SRaw0023

namespace EdenSeven.Reprice.Bill00230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00230 EdenSeven.Reprice.V0023
theorem repaired : repairs 0 flagL payL payR c0023 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill00230
#print axioms EdenSeven.Reprice.Bill00230.repaired
