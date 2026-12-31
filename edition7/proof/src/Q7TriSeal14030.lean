import Q7TriBill14030
import Q7TriFix14030
import Q7TriLaw14030

namespace EdenSeven.Reprice.Bill14030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14030 EdenSeven.Reprice.V1403

theorem checked : Completed 14 flagL flagR payL payR c1403 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill14030
#print axioms EdenSeven.Reprice.Bill14030.checked
