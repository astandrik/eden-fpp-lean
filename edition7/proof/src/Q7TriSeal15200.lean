import Q7TriBill15200
import Q7TriFix15200
import Q7TriLaw15200

namespace EdenSeven.Reprice.Bill15200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15200 EdenSeven.Reprice.V1520

theorem checked : Completed 15 flagL flagR payL payR c1520 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill15200
#print axioms EdenSeven.Reprice.Bill15200.checked
