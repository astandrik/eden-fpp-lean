import Q7TriBill11230
import Q7TriFix11230
import Q7TriLaw11230

namespace EdenSeven.Reprice.Bill11230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11230 EdenSeven.Reprice.V1123

theorem checked : Completed 11 flagL flagR payL payR c1123 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill11230
#print axioms EdenSeven.Reprice.Bill11230.checked
