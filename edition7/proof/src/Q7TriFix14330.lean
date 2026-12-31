import Q7TriTree14330
import Q7SRaw1433

namespace EdenSeven.Reprice.Bill14330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14330 EdenSeven.Reprice.V1433
theorem repaired : repairs 14 flagL payL payR c1433 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill14330
#print axioms EdenSeven.Reprice.Bill14330.repaired
