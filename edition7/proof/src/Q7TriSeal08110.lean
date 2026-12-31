import Q7TriBill08110
import Q7TriFix08110
import Q7TriLaw08110

namespace EdenSeven.Reprice.Bill08110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08110 EdenSeven.Reprice.V0811

theorem checked : Completed 8 flagL flagR payL payR c0811 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill08110
#print axioms EdenSeven.Reprice.Bill08110.checked
