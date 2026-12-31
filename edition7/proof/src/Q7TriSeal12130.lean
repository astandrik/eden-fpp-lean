import Q7TriBill12130
import Q7TriFix12130
import Q7TriLaw12130

namespace EdenSeven.Reprice.Bill12130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12130 EdenSeven.Reprice.V1213

theorem checked : Completed 12 flagL flagR payL payR c1213 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill12130
#print axioms EdenSeven.Reprice.Bill12130.checked
