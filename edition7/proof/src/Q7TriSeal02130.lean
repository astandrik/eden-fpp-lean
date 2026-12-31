import Q7TriBill02130
import Q7TriFix02130
import Q7TriLaw02130

namespace EdenSeven.Reprice.Bill02130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02130 EdenSeven.Reprice.V0213

theorem checked : Completed 2 flagL flagR payL payR c0213 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill02130
#print axioms EdenSeven.Reprice.Bill02130.checked
