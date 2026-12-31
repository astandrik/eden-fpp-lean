import Q7TriBill09120
import Q7TriFix09120
import Q7TriLaw09120

namespace EdenSeven.Reprice.Bill09120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09120 EdenSeven.Reprice.V0912

theorem checked : Completed 9 flagL flagR payL payR c0912 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill09120
#print axioms EdenSeven.Reprice.Bill09120.checked
