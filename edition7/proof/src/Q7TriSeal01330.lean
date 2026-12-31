import Q7TriBill01330
import Q7TriFix01330
import Q7TriLaw01330

namespace EdenSeven.Reprice.Bill01330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01330 EdenSeven.Reprice.V0133

theorem checked : Completed 1 flagL flagR payL payR c0133 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill01330
#print axioms EdenSeven.Reprice.Bill01330.checked
