import Q7TriTree14020
import Q7SRaw1402

namespace EdenSeven.Reprice.Bill14020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14020 EdenSeven.Reprice.V1402
theorem repaired : repairs 14 flagL payL payR c1402 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill14020
#print axioms EdenSeven.Reprice.Bill14020.repaired
