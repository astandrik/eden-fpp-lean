import Q7TriTree04100
import Q7SRaw0410

namespace EdenSeven.Reprice.Bill04100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04100 EdenSeven.Reprice.V0410
theorem repaired : repairs 4 flagL payL payR c0410 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill04100
#print axioms EdenSeven.Reprice.Bill04100.repaired
