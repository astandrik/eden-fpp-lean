import Q7TriBill11200
import Q7TriFix11200
import Q7TriLaw11200

namespace EdenSeven.Reprice.Bill11200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11200 EdenSeven.Reprice.V1120

theorem checked : Completed 11 flagL flagR payL payR c1120 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill11200
#print axioms EdenSeven.Reprice.Bill11200.checked
