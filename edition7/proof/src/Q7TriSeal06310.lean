import Q7TriBill06310
import Q7TriFix06310
import Q7TriLaw06310

namespace EdenSeven.Reprice.Bill06310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06310 EdenSeven.Reprice.V0631

theorem checked : Completed 6 flagL flagR payL payR c0631 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill06310
#print axioms EdenSeven.Reprice.Bill06310.checked
