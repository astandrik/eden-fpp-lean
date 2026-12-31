import Q7TriBill02120
import Q7TriFix02120
import Q7TriLaw02120

namespace EdenSeven.Reprice.Bill02120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02120 EdenSeven.Reprice.V0212

theorem checked : Completed 2 flagL flagR payL payR c0212 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill02120
#print axioms EdenSeven.Reprice.Bill02120.checked
