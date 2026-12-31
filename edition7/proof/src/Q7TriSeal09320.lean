import Q7TriBill09320
import Q7TriFix09320
import Q7TriLaw09320

namespace EdenSeven.Reprice.Bill09320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09320 EdenSeven.Reprice.V0932

theorem checked : Completed 9 flagL flagR payL payR c0932 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill09320
#print axioms EdenSeven.Reprice.Bill09320.checked
