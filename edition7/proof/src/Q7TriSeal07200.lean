import Q7TriBill07200
import Q7TriFix07200
import Q7TriLaw07200

namespace EdenSeven.Reprice.Bill07200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07200 EdenSeven.Reprice.V0720

theorem checked : Completed 7 flagL flagR payL payR c0720 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill07200
#print axioms EdenSeven.Reprice.Bill07200.checked
