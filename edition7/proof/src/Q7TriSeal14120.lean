import Q7TriBill14120
import Q7TriFix14120
import Q7TriLaw14120

namespace EdenSeven.Reprice.Bill14120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14120 EdenSeven.Reprice.V1412

theorem checked : Completed 14 flagL flagR payL payR c1412 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill14120
#print axioms EdenSeven.Reprice.Bill14120.checked
