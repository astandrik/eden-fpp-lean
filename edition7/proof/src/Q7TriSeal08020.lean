import Q7TriBill08020
import Q7TriFix08020
import Q7TriLaw08020

namespace EdenSeven.Reprice.Bill08020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08020 EdenSeven.Reprice.V0802

theorem checked : Completed 8 flagL flagR payL payR c0802 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill08020
#print axioms EdenSeven.Reprice.Bill08020.checked
