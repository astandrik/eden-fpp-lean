import Q7TriTree13220
import Q7SRaw1322

namespace EdenSeven.Reprice.Bill13220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13220 EdenSeven.Reprice.V1322
theorem repaired : repairs 13 flagL payL payR c1322 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill13220
#print axioms EdenSeven.Reprice.Bill13220.repaired
