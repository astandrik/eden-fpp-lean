import Q7TriBill06300
import Q7TriFix06300
import Q7TriLaw06300

namespace EdenSeven.Reprice.Bill06300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06300 EdenSeven.Reprice.V0630

theorem checked : Completed 6 flagL flagR payL payR c0630 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill06300
#print axioms EdenSeven.Reprice.Bill06300.checked
