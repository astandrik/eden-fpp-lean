import Q7TriBill14110
import Q7TriFix14110
import Q7TriLaw14110

namespace EdenSeven.Reprice.Bill14110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14110 EdenSeven.Reprice.V1411

theorem checked : Completed 14 flagL flagR payL payR c1411 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill14110
#print axioms EdenSeven.Reprice.Bill14110.checked
