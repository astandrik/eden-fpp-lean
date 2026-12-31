import Q7TriBill04320
import Q7TriFix04320
import Q7TriLaw04320

namespace EdenSeven.Reprice.Bill04320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04320 EdenSeven.Reprice.V0432

theorem checked : Completed 4 flagL flagR payL payR c0432 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill04320
#print axioms EdenSeven.Reprice.Bill04320.checked
