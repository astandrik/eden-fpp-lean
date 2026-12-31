import Q7TriBill15120
import Q7TriFix15120
import Q7TriLaw15120

namespace EdenSeven.Reprice.Bill15120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15120 EdenSeven.Reprice.V1512

theorem checked : Completed 15 flagL flagR payL payR c1512 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill15120
#print axioms EdenSeven.Reprice.Bill15120.checked
