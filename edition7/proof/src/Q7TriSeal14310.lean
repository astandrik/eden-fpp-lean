import Q7TriBill14310
import Q7TriFix14310
import Q7TriLaw14310

namespace EdenSeven.Reprice.Bill14310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14310 EdenSeven.Reprice.V1431

theorem checked : Completed 14 flagL flagR payL payR c1431 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill14310
#print axioms EdenSeven.Reprice.Bill14310.checked
