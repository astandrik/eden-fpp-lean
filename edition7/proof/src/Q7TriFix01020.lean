import Q7TriTree01020
import Q7SRaw0102

namespace EdenSeven.Reprice.Bill01020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01020 EdenSeven.Reprice.V0102
theorem repaired : repairs 1 flagL payL payR c0102 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill01020
#print axioms EdenSeven.Reprice.Bill01020.repaired
