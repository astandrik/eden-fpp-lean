import Q7TriBill15000
import Q7TriFix15000
import Q7TriLaw15000

namespace EdenSeven.Reprice.Bill15000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15000 EdenSeven.Reprice.V1500

theorem checked : Completed 15 flagL flagR payL payR c1500 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill15000
#print axioms EdenSeven.Reprice.Bill15000.checked
