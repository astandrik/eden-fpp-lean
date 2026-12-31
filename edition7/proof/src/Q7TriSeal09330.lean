import Q7TriBill09330
import Q7TriFix09330
import Q7TriLaw09330

namespace EdenSeven.Reprice.Bill09330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09330 EdenSeven.Reprice.V0933

theorem checked : Completed 9 flagL flagR payL payR c0933 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill09330
#print axioms EdenSeven.Reprice.Bill09330.checked
