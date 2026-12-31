import Q7TriBill02230
import Q7TriFix02230
import Q7TriLaw02230

namespace EdenSeven.Reprice.Bill02230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02230 EdenSeven.Reprice.V0223

theorem checked : Completed 2 flagL flagR payL payR c0223 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill02230
#print axioms EdenSeven.Reprice.Bill02230.checked
