import Q7TriBill08310
import Q7TriFix08310
import Q7TriLaw08310

namespace EdenSeven.Reprice.Bill08310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08310 EdenSeven.Reprice.V0831

theorem checked : Completed 8 flagL flagR payL payR c0831 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill08310
#print axioms EdenSeven.Reprice.Bill08310.checked
