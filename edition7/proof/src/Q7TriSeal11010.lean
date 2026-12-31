import Q7TriBill11010
import Q7TriFix11010
import Q7TriLaw11010

namespace EdenSeven.Reprice.Bill11010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11010 EdenSeven.Reprice.V1101

theorem checked : Completed 11 flagL flagR payL payR c1101 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill11010
#print axioms EdenSeven.Reprice.Bill11010.checked
