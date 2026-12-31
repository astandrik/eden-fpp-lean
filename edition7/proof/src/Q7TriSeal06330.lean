import Q7TriBill06330
import Q7TriFix06330
import Q7TriLaw06330

namespace EdenSeven.Reprice.Bill06330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06330 EdenSeven.Reprice.V0633

theorem checked : Completed 6 flagL flagR payL payR c0633 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill06330
#print axioms EdenSeven.Reprice.Bill06330.checked
