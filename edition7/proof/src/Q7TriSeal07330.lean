import Q7TriBill07330
import Q7TriFix07330
import Q7TriLaw07330

namespace EdenSeven.Reprice.Bill07330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07330 EdenSeven.Reprice.V0733

theorem checked : Completed 7 flagL flagR payL payR c0733 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill07330
#print axioms EdenSeven.Reprice.Bill07330.checked
