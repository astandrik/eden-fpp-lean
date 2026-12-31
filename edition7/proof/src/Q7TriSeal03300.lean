import Q7TriBill03300
import Q7TriFix03300
import Q7TriLaw03300

namespace EdenSeven.Reprice.Bill03300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03300 EdenSeven.Reprice.V0330

theorem checked : Completed 3 flagL flagR payL payR c0330 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill03300
#print axioms EdenSeven.Reprice.Bill03300.checked
