import Q7TriBill09230
import Q7TriFix09230
import Q7TriLaw09230

namespace EdenSeven.Reprice.Bill09230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09230 EdenSeven.Reprice.V0923

theorem checked : Completed 9 flagL flagR payL payR c0923 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill09230
#print axioms EdenSeven.Reprice.Bill09230.checked
