import Q7TriBill03210
import Q7TriFix03210
import Q7TriLaw03210

namespace EdenSeven.Reprice.Bill03210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03210 EdenSeven.Reprice.V0321

theorem checked : Completed 3 flagL flagR payL payR c0321 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill03210
#print axioms EdenSeven.Reprice.Bill03210.checked
