import Q7TriBill15310
import Q7TriFix15310
import Q7TriLaw15310

namespace EdenSeven.Reprice.Bill15310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15310 EdenSeven.Reprice.V1531

theorem checked : Completed 15 flagL flagR payL payR c1531 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill15310
#print axioms EdenSeven.Reprice.Bill15310.checked
