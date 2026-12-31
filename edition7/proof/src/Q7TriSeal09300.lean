import Q7TriBill09300
import Q7TriFix09300
import Q7TriLaw09300

namespace EdenSeven.Reprice.Bill09300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09300 EdenSeven.Reprice.V0930

theorem checked : Completed 9 flagL flagR payL payR c0930 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill09300
#print axioms EdenSeven.Reprice.Bill09300.checked
