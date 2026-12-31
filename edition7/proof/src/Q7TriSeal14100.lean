import Q7TriBill14100
import Q7TriFix14100
import Q7TriLaw14100

namespace EdenSeven.Reprice.Bill14100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14100 EdenSeven.Reprice.V1410

theorem checked : Completed 14 flagL flagR payL payR c1410 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill14100
#print axioms EdenSeven.Reprice.Bill14100.checked
