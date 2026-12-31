import Q7TriTree07020
import Q7SRaw0702

namespace EdenSeven.Reprice.Bill07020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07020 EdenSeven.Reprice.V0702
theorem repaired : repairs 7 flagL payL payR c0702 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill07020
#print axioms EdenSeven.Reprice.Bill07020.repaired
