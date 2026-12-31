import Q7TriBill11000
import Q7TriFix11000
import Q7TriLaw11000

namespace EdenSeven.Reprice.Bill11000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11000 EdenSeven.Reprice.V1100

theorem checked : Completed 11 flagL flagR payL payR c1100 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill11000
#print axioms EdenSeven.Reprice.Bill11000.checked
