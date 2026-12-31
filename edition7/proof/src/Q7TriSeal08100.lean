import Q7TriBill08100
import Q7TriFix08100
import Q7TriLaw08100

namespace EdenSeven.Reprice.Bill08100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08100 EdenSeven.Reprice.V0810

theorem checked : Completed 8 flagL flagR payL payR c0810 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill08100
#print axioms EdenSeven.Reprice.Bill08100.checked
