import Q7TriBill14130
import Q7TriFix14130
import Q7TriLaw14130

namespace EdenSeven.Reprice.Bill14130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14130 EdenSeven.Reprice.V1413

theorem checked : Completed 14 flagL flagR payL payR c1413 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill14130
#print axioms EdenSeven.Reprice.Bill14130.checked
