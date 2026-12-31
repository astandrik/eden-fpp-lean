import Q7TriBill04230
import Q7TriFix04230
import Q7TriLaw04230

namespace EdenSeven.Reprice.Bill04230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04230 EdenSeven.Reprice.V0423

theorem checked : Completed 4 flagL flagR payL payR c0423 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill04230
#print axioms EdenSeven.Reprice.Bill04230.checked
