import Q7TriBill08200
import Q7TriFix08200
import Q7TriLaw08200

namespace EdenSeven.Reprice.Bill08200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08200 EdenSeven.Reprice.V0820

theorem checked : Completed 8 flagL flagR payL payR c0820 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill08200
#print axioms EdenSeven.Reprice.Bill08200.checked
