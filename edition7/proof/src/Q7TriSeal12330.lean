import Q7TriBill12330
import Q7TriFix12330
import Q7TriLaw12330

namespace EdenSeven.Reprice.Bill12330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12330 EdenSeven.Reprice.V1233

theorem checked : Completed 12 flagL flagR payL payR c1233 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill12330
#print axioms EdenSeven.Reprice.Bill12330.checked
