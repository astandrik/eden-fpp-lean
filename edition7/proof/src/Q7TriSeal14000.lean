import Q7TriBill14000
import Q7TriFix14000
import Q7TriLaw14000

namespace EdenSeven.Reprice.Bill14000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14000 EdenSeven.Reprice.V1400

theorem checked : Completed 14 flagL flagR payL payR c1400 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill14000
#print axioms EdenSeven.Reprice.Bill14000.checked
