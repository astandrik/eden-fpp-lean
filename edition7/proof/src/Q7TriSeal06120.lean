import Q7TriBill06120
import Q7TriFix06120
import Q7TriLaw06120

namespace EdenSeven.Reprice.Bill06120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06120 EdenSeven.Reprice.V0612

theorem checked : Completed 6 flagL flagR payL payR c0612 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill06120
#print axioms EdenSeven.Reprice.Bill06120.checked
