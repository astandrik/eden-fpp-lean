import Q7TriBill14200
import Q7TriFix14200
import Q7TriLaw14200

namespace EdenSeven.Reprice.Bill14200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14200 EdenSeven.Reprice.V1420

theorem checked : Completed 14 flagL flagR payL payR c1420 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill14200
#print axioms EdenSeven.Reprice.Bill14200.checked
