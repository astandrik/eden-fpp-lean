import Q7TriBill11310
import Q7TriFix11310
import Q7TriLaw11310

namespace EdenSeven.Reprice.Bill11310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11310 EdenSeven.Reprice.V1131

theorem checked : Completed 11 flagL flagR payL payR c1131 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill11310
#print axioms EdenSeven.Reprice.Bill11310.checked
