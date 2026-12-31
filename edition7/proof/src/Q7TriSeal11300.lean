import Q7TriBill11300
import Q7TriFix11300
import Q7TriLaw11300

namespace EdenSeven.Reprice.Bill11300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11300 EdenSeven.Reprice.V1130

theorem checked : Completed 11 flagL flagR payL payR c1130 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill11300
#print axioms EdenSeven.Reprice.Bill11300.checked
