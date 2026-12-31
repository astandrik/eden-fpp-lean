import Q7TriTree16010
import Q7SRaw1601

namespace EdenSeven.Reprice.Bill16010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R16010 EdenSeven.Reprice.V1601
theorem repaired : repairs 16 flagL payL payR c1601 fixes = true := by decide +kernel

end EdenSeven.Reprice.Bill16010
#print axioms EdenSeven.Reprice.Bill16010.repaired
