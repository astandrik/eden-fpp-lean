import Q7TriBill03230
import Q7TriFix03230
import Q7TriLaw03230

namespace EdenSeven.Reprice.Bill03230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03230 EdenSeven.Reprice.V0323

theorem checked : Completed 3 flagL flagR payL payR c0323 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill03230
#print axioms EdenSeven.Reprice.Bill03230.checked
