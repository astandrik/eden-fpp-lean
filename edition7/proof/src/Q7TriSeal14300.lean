import Q7TriBill14300
import Q7TriFix14300
import Q7TriLaw14300

namespace EdenSeven.Reprice.Bill14300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14300 EdenSeven.Reprice.V1430

theorem checked : Completed 14 flagL flagR payL payR c1430 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill14300
#print axioms EdenSeven.Reprice.Bill14300.checked
