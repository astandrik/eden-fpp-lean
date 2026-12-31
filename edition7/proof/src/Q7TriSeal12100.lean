import Q7TriBill12100
import Q7TriFix12100
import Q7TriLaw12100

namespace EdenSeven.Reprice.Bill12100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12100 EdenSeven.Reprice.V1210

theorem checked : Completed 12 flagL flagR payL payR c1210 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill12100
#print axioms EdenSeven.Reprice.Bill12100.checked
