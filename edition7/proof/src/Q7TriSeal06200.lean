import Q7TriBill06200
import Q7TriFix06200
import Q7TriLaw06200

namespace EdenSeven.Reprice.Bill06200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06200 EdenSeven.Reprice.V0620

theorem checked : Completed 6 flagL flagR payL payR c0620 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill06200
#print axioms EdenSeven.Reprice.Bill06200.checked
