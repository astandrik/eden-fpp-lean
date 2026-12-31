import Q7TriBill09000
import Q7TriFix09000
import Q7TriLaw09000

namespace EdenSeven.Reprice.Bill09000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09000 EdenSeven.Reprice.V0900

theorem checked : Completed 9 flagL flagR payL payR c0900 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill09000
#print axioms EdenSeven.Reprice.Bill09000.checked
