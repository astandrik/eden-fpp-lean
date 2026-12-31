import Q7TriBill12110
import Q7TriFix12110
import Q7TriLaw12110

namespace EdenSeven.Reprice.Bill12110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12110 EdenSeven.Reprice.V1211

theorem checked : Completed 12 flagL flagR payL payR c1211 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill12110
#print axioms EdenSeven.Reprice.Bill12110.checked
