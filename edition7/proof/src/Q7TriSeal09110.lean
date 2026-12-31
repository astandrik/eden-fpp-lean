import Q7TriBill09110
import Q7TriFix09110
import Q7TriLaw09110

namespace EdenSeven.Reprice.Bill09110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09110 EdenSeven.Reprice.V0911

theorem checked : Completed 9 flagL flagR payL payR c0911 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill09110
#print axioms EdenSeven.Reprice.Bill09110.checked
