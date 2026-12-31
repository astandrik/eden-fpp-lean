import Q7TriBill15110
import Q7TriFix15110
import Q7TriLaw15110

namespace EdenSeven.Reprice.Bill15110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15110 EdenSeven.Reprice.V1511

theorem checked : Completed 15 flagL flagR payL payR c1511 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill15110
#print axioms EdenSeven.Reprice.Bill15110.checked
