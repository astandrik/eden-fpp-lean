import Q7TriBill11020
import Q7TriFix11020
import Q7TriLaw11020

namespace EdenSeven.Reprice.Bill11020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11020 EdenSeven.Reprice.V1102

theorem checked : Completed 11 flagL flagR payL payR c1102 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill11020
#print axioms EdenSeven.Reprice.Bill11020.checked
