import Q7TriBill08120
import Q7TriFix08120
import Q7TriLaw08120

namespace EdenSeven.Reprice.Bill08120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08120 EdenSeven.Reprice.V0812

theorem checked : Completed 8 flagL flagR payL payR c0812 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill08120
#print axioms EdenSeven.Reprice.Bill08120.checked
