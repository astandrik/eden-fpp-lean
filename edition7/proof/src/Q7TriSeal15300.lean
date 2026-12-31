import Q7TriBill15300
import Q7TriFix15300
import Q7TriLaw15300

namespace EdenSeven.Reprice.Bill15300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15300 EdenSeven.Reprice.V1530

theorem checked : Completed 15 flagL flagR payL payR c1530 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill15300
#print axioms EdenSeven.Reprice.Bill15300.checked
