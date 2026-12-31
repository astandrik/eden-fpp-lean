import Q7TriBill07120
import Q7TriFix07120
import Q7TriLaw07120

namespace EdenSeven.Reprice.Bill07120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07120 EdenSeven.Reprice.V0712

theorem checked : Completed 7 flagL flagR payL payR c0712 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill07120
#print axioms EdenSeven.Reprice.Bill07120.checked
