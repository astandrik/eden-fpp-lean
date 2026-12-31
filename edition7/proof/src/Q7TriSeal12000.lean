import Q7TriBill12000
import Q7TriFix12000
import Q7TriLaw12000

namespace EdenSeven.Reprice.Bill12000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12000 EdenSeven.Reprice.V1200

theorem checked : Completed 12 flagL flagR payL payR c1200 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill12000
#print axioms EdenSeven.Reprice.Bill12000.checked
