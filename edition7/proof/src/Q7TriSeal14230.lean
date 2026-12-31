import Q7TriBill14230
import Q7TriFix14230
import Q7TriLaw14230

namespace EdenSeven.Reprice.Bill14230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14230 EdenSeven.Reprice.V1423

theorem checked : Completed 14 flagL flagR payL payR c1423 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill14230
#print axioms EdenSeven.Reprice.Bill14230.checked
