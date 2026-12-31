import Q7TriBill08230
import Q7TriFix08230
import Q7TriLaw08230

namespace EdenSeven.Reprice.Bill08230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08230 EdenSeven.Reprice.V0823

theorem checked : Completed 8 flagL flagR payL payR c0823 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill08230
#print axioms EdenSeven.Reprice.Bill08230.checked
