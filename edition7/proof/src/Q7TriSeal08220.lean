import Q7TriBill08220
import Q7TriFix08220
import Q7TriLaw08220

namespace EdenSeven.Reprice.Bill08220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08220 EdenSeven.Reprice.V0822

theorem checked : Completed 8 flagL flagR payL payR c0822 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill08220
#print axioms EdenSeven.Reprice.Bill08220.checked
