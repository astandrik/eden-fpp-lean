import Q7TriBill15100
import Q7TriFix15100
import Q7TriLaw15100

namespace EdenSeven.Reprice.Bill15100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15100 EdenSeven.Reprice.V1510

theorem checked : Completed 15 flagL flagR payL payR c1510 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill15100
#print axioms EdenSeven.Reprice.Bill15100.checked
