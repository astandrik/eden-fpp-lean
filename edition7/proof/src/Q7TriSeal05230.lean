import Q7TriBill05230
import Q7TriFix05230
import Q7TriLaw05230

namespace EdenSeven.Reprice.Bill05230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05230 EdenSeven.Reprice.V0523

theorem checked : Completed 5 flagL flagR payL payR c0523 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill05230
#print axioms EdenSeven.Reprice.Bill05230.checked
