import Q7TriBill08330
import Q7TriFix08330
import Q7TriLaw08330

namespace EdenSeven.Reprice.Bill08330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08330 EdenSeven.Reprice.V0833

theorem checked : Completed 8 flagL flagR payL payR c0833 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill08330
#print axioms EdenSeven.Reprice.Bill08330.checked
