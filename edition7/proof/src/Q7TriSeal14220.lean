import Q7TriBill14220
import Q7TriFix14220
import Q7TriLaw14220

namespace EdenSeven.Reprice.Bill14220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14220 EdenSeven.Reprice.V1422

theorem checked : Completed 14 flagL flagR payL payR c1422 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill14220
#print axioms EdenSeven.Reprice.Bill14220.checked
