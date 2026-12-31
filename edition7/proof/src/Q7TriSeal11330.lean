import Q7TriBill11330
import Q7TriFix11330
import Q7TriLaw11330

namespace EdenSeven.Reprice.Bill11330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11330 EdenSeven.Reprice.V1133

theorem checked : Completed 11 flagL flagR payL payR c1133 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill11330
#print axioms EdenSeven.Reprice.Bill11330.checked
