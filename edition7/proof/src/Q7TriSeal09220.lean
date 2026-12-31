import Q7TriBill09220
import Q7TriFix09220
import Q7TriLaw09220

namespace EdenSeven.Reprice.Bill09220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09220 EdenSeven.Reprice.V0922

theorem checked : Completed 9 flagL flagR payL payR c0922 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill09220
#print axioms EdenSeven.Reprice.Bill09220.checked
