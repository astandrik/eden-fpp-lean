import Q7TriBill04130
import Q7TriFix04130
import Q7TriLaw04130

namespace EdenSeven.Reprice.Bill04130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04130 EdenSeven.Reprice.V0413

theorem checked : Completed 4 flagL flagR payL payR c0413 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill04130
#print axioms EdenSeven.Reprice.Bill04130.checked
