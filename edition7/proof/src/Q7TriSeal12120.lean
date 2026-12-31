import Q7TriBill12120
import Q7TriFix12120
import Q7TriLaw12120

namespace EdenSeven.Reprice.Bill12120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12120 EdenSeven.Reprice.V1212

theorem checked : Completed 12 flagL flagR payL payR c1212 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill12120
#print axioms EdenSeven.Reprice.Bill12120.checked
