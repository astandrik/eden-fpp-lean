import Q7TriBill05030
import Q7TriFix05030
import Q7TriLaw05030

namespace EdenSeven.Reprice.Bill05030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05030 EdenSeven.Reprice.V0503

theorem checked : Completed 5 flagL flagR payL payR c0503 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill05030
#print axioms EdenSeven.Reprice.Bill05030.checked
