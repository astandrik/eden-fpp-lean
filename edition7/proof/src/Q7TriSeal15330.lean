import Q7TriBill15330
import Q7TriFix15330
import Q7TriLaw15330

namespace EdenSeven.Reprice.Bill15330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15330 EdenSeven.Reprice.V1533

theorem checked : Completed 15 flagL flagR payL payR c1533 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill15330
#print axioms EdenSeven.Reprice.Bill15330.checked
