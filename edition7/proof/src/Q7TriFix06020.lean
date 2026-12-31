import Q7TriTree06020
import Q7SRaw0602

namespace EdenSeven.Reprice.Bill06020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06020 EdenSeven.Reprice.V0602
theorem repaired : repairs 6 flagL payL payR c0602 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill06020
#print axioms EdenSeven.Reprice.Bill06020.repaired
