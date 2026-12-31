import Q7TriBill06110
import Q7TriFix06110
import Q7TriLaw06110

namespace EdenSeven.Reprice.Bill06110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06110 EdenSeven.Reprice.V0611

theorem checked : Completed 6 flagL flagR payL payR c0611 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill06110
#print axioms EdenSeven.Reprice.Bill06110.checked
