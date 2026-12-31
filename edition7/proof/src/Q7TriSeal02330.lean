import Q7TriBill02330
import Q7TriFix02330
import Q7TriLaw02330

namespace EdenSeven.Reprice.Bill02330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02330 EdenSeven.Reprice.V0233

theorem checked : Completed 2 flagL flagR payL payR c0233 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill02330
#print axioms EdenSeven.Reprice.Bill02330.checked
