import Q7TriBill11120
import Q7TriFix11120
import Q7TriLaw11120

namespace EdenSeven.Reprice.Bill11120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11120 EdenSeven.Reprice.V1112

theorem checked : Completed 11 flagL flagR payL payR c1112 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill11120
#print axioms EdenSeven.Reprice.Bill11120.checked
