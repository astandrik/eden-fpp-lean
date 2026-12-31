import Q7TriBill03120
import Q7TriFix03120
import Q7TriLaw03120

namespace EdenSeven.Reprice.Bill03120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03120 EdenSeven.Reprice.V0312

theorem checked : Completed 3 flagL flagR payL payR c0312 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill03120
#print axioms EdenSeven.Reprice.Bill03120.checked
