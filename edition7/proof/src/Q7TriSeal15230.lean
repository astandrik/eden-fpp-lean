import Q7TriBill15230
import Q7TriFix15230
import Q7TriLaw15230

namespace EdenSeven.Reprice.Bill15230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15230 EdenSeven.Reprice.V1523

theorem checked : Completed 15 flagL flagR payL payR c1523 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill15230
#print axioms EdenSeven.Reprice.Bill15230.checked
