import Q7TriBill11220
import Q7TriFix11220
import Q7TriLaw11220

namespace EdenSeven.Reprice.Bill11220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11220 EdenSeven.Reprice.V1122

theorem checked : Completed 11 flagL flagR payL payR c1122 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill11220
#print axioms EdenSeven.Reprice.Bill11220.checked
