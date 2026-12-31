import Q7TriTree01320
import Q7SRaw0132

namespace EdenSeven.Reprice.Bill01320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01320 EdenSeven.Reprice.V0132
theorem repaired : repairs 1 flagL payL payR c0132 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill01320
#print axioms EdenSeven.Reprice.Bill01320.repaired
