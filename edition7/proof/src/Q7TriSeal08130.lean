import Q7TriBill08130
import Q7TriFix08130
import Q7TriLaw08130

namespace EdenSeven.Reprice.Bill08130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08130 EdenSeven.Reprice.V0813

theorem checked : Completed 8 flagL flagR payL payR c0813 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill08130
#print axioms EdenSeven.Reprice.Bill08130.checked
