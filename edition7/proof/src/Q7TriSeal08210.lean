import Q7TriBill08210
import Q7TriFix08210
import Q7TriLaw08210

namespace EdenSeven.Reprice.Bill08210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08210 EdenSeven.Reprice.V0821

theorem checked : Completed 8 flagL flagR payL payR c0821 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill08210
#print axioms EdenSeven.Reprice.Bill08210.checked
