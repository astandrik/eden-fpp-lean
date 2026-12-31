import Q7TriBill11110
import Q7TriFix11110
import Q7TriLaw11110

namespace EdenSeven.Reprice.Bill11110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11110 EdenSeven.Reprice.V1111

theorem checked : Completed 11 flagL flagR payL payR c1111 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill11110
#print axioms EdenSeven.Reprice.Bill11110.checked
