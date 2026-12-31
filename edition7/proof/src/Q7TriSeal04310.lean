import Q7TriBill04310
import Q7TriFix04310
import Q7TriLaw04310

namespace EdenSeven.Reprice.Bill04310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04310 EdenSeven.Reprice.V0431

theorem checked : Completed 4 flagL flagR payL payR c0431 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill04310
#print axioms EdenSeven.Reprice.Bill04310.checked
