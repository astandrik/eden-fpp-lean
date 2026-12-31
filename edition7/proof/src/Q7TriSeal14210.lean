import Q7TriBill14210
import Q7TriFix14210
import Q7TriLaw14210

namespace EdenSeven.Reprice.Bill14210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14210 EdenSeven.Reprice.V1421

theorem checked : Completed 14 flagL flagR payL payR c1421 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill14210
#print axioms EdenSeven.Reprice.Bill14210.checked
