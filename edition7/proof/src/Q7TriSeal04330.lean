import Q7TriBill04330
import Q7TriFix04330
import Q7TriLaw04330

namespace EdenSeven.Reprice.Bill04330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04330 EdenSeven.Reprice.V0433

theorem checked : Completed 4 flagL flagR payL payR c0433 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill04330
#print axioms EdenSeven.Reprice.Bill04330.checked
