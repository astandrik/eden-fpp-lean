import Q7TriBill15130
import Q7TriFix15130
import Q7TriLaw15130

namespace EdenSeven.Reprice.Bill15130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15130 EdenSeven.Reprice.V1513

theorem checked : Completed 15 flagL flagR payL payR c1513 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill15130
#print axioms EdenSeven.Reprice.Bill15130.checked
