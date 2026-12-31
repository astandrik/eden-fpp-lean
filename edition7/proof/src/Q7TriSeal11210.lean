import Q7TriBill11210
import Q7TriFix11210
import Q7TriLaw11210

namespace EdenSeven.Reprice.Bill11210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11210 EdenSeven.Reprice.V1121

theorem checked : Completed 11 flagL flagR payL payR c1121 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill11210
#print axioms EdenSeven.Reprice.Bill11210.checked
