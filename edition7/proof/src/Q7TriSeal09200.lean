import Q7TriBill09200
import Q7TriFix09200
import Q7TriLaw09200

namespace EdenSeven.Reprice.Bill09200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09200 EdenSeven.Reprice.V0920

theorem checked : Completed 9 flagL flagR payL payR c0920 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill09200
#print axioms EdenSeven.Reprice.Bill09200.checked
