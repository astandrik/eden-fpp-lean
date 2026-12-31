import Q7TriBill15320
import Q7TriFix15320
import Q7TriLaw15320

namespace EdenSeven.Reprice.Bill15320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15320 EdenSeven.Reprice.V1532

theorem checked : Completed 15 flagL flagR payL payR c1532 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill15320
#print axioms EdenSeven.Reprice.Bill15320.checked
