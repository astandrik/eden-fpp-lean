import Q7TriBill14320
import Q7TriFix14320
import Q7TriLaw14320

namespace EdenSeven.Reprice.Bill14320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14320 EdenSeven.Reprice.V1432

theorem checked : Completed 14 flagL flagR payL payR c1432 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill14320
#print axioms EdenSeven.Reprice.Bill14320.checked
