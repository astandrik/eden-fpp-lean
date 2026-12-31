import Q7TriBill15030
import Q7TriFix15030
import Q7TriLaw15030

namespace EdenSeven.Reprice.Bill15030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15030 EdenSeven.Reprice.V1503

theorem checked : Completed 15 flagL flagR payL payR c1503 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill15030
#print axioms EdenSeven.Reprice.Bill15030.checked
