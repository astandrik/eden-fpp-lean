import Q7TriBill08030
import Q7TriFix08030
import Q7TriLaw08030

namespace EdenSeven.Reprice.Bill08030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08030 EdenSeven.Reprice.V0803

theorem checked : Completed 8 flagL flagR payL payR c0803 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill08030
#print axioms EdenSeven.Reprice.Bill08030.checked
