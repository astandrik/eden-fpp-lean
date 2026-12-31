import Q7TriBill05130
import Q7TriFix05130
import Q7TriLaw05130

namespace EdenSeven.Reprice.Bill05130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05130 EdenSeven.Reprice.V0513

theorem checked : Completed 5 flagL flagR payL payR c0513 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill05130
#print axioms EdenSeven.Reprice.Bill05130.checked
