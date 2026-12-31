import Q7TriBill04100
import Q7TriFix04100
import Q7TriLaw04100

namespace EdenSeven.Reprice.Bill04100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04100 EdenSeven.Reprice.V0410

theorem checked : Completed 4 flagL flagR payL payR c0410 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill04100
#print axioms EdenSeven.Reprice.Bill04100.checked
