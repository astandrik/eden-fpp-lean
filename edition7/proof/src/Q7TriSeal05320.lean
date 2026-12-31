import Q7TriBill05320
import Q7TriFix05320
import Q7TriLaw05320

namespace EdenSeven.Reprice.Bill05320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05320 EdenSeven.Reprice.V0532

theorem checked : Completed 5 flagL flagR payL payR c0532 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill05320
#print axioms EdenSeven.Reprice.Bill05320.checked
