import Q7TriBill11100
import Q7TriFix11100
import Q7TriLaw11100

namespace EdenSeven.Reprice.Bill11100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11100 EdenSeven.Reprice.V1110

theorem checked : Completed 11 flagL flagR payL payR c1110 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill11100
#print axioms EdenSeven.Reprice.Bill11100.checked
