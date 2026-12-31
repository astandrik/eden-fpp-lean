import Q7TriBill13300
import Q7TriFix13300
import Q7TriLaw13300

namespace EdenSeven.Reprice.Bill13300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13300 EdenSeven.Reprice.V1330

theorem checked : Completed 13 flagL flagR payL payR c1330 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill13300
#print axioms EdenSeven.Reprice.Bill13300.checked
