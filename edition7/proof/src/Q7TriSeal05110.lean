import Q7TriBill05110
import Q7TriFix05110
import Q7TriLaw05110

namespace EdenSeven.Reprice.Bill05110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05110 EdenSeven.Reprice.V0511

theorem checked : Completed 5 flagL flagR payL payR c0511 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill05110
#print axioms EdenSeven.Reprice.Bill05110.checked
