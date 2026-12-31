import Q7TriBill08000
import Q7TriFix08000
import Q7TriLaw08000

namespace EdenSeven.Reprice.Bill08000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08000 EdenSeven.Reprice.V0800

theorem checked : Completed 8 flagL flagR payL payR c0800 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill08000
#print axioms EdenSeven.Reprice.Bill08000.checked
