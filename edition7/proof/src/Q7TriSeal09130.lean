import Q7TriBill09130
import Q7TriFix09130
import Q7TriLaw09130

namespace EdenSeven.Reprice.Bill09130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09130 EdenSeven.Reprice.V0913

theorem checked : Completed 9 flagL flagR payL payR c0913 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill09130
#print axioms EdenSeven.Reprice.Bill09130.checked
