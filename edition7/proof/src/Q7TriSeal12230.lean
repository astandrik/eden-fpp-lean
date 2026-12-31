import Q7TriBill12230
import Q7TriFix12230
import Q7TriLaw12230

namespace EdenSeven.Reprice.Bill12230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12230 EdenSeven.Reprice.V1223

theorem checked : Completed 12 flagL flagR payL payR c1223 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill12230
#print axioms EdenSeven.Reprice.Bill12230.checked
