import Q7TriBill09210
import Q7TriFix09210
import Q7TriLaw09210

namespace EdenSeven.Reprice.Bill09210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09210 EdenSeven.Reprice.V0921

theorem checked : Completed 9 flagL flagR payL payR c0921 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill09210
#print axioms EdenSeven.Reprice.Bill09210.checked
