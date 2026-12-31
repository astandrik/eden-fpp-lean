import Q7TriBill04120
import Q7TriFix04120
import Q7TriLaw04120

namespace EdenSeven.Reprice.Bill04120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04120 EdenSeven.Reprice.V0412

theorem checked : Completed 4 flagL flagR payL payR c0412 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill04120
#print axioms EdenSeven.Reprice.Bill04120.checked
