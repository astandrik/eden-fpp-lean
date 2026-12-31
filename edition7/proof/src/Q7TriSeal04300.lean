import Q7TriBill04300
import Q7TriFix04300
import Q7TriLaw04300

namespace EdenSeven.Reprice.Bill04300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04300 EdenSeven.Reprice.V0430

theorem checked : Completed 4 flagL flagR payL payR c0430 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill04300
#print axioms EdenSeven.Reprice.Bill04300.checked
