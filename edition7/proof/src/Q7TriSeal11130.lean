import Q7TriBill11130
import Q7TriFix11130
import Q7TriLaw11130

namespace EdenSeven.Reprice.Bill11130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11130 EdenSeven.Reprice.V1113

theorem checked : Completed 11 flagL flagR payL payR c1113 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill11130
#print axioms EdenSeven.Reprice.Bill11130.checked
