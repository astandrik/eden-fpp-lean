import Q7TriBill12200
import Q7TriFix12200
import Q7TriLaw12200

namespace EdenSeven.Reprice.Bill12200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12200 EdenSeven.Reprice.V1220

theorem checked : Completed 12 flagL flagR payL payR c1220 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill12200
#print axioms EdenSeven.Reprice.Bill12200.checked
