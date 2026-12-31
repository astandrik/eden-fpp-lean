import Q7TriBill11320
import Q7TriFix11320
import Q7TriLaw11320

namespace EdenSeven.Reprice.Bill11320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11320 EdenSeven.Reprice.V1132

theorem checked : Completed 11 flagL flagR payL payR c1132 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill11320
#print axioms EdenSeven.Reprice.Bill11320.checked
