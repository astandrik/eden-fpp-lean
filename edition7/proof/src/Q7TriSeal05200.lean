import Q7TriBill05200
import Q7TriFix05200
import Q7TriLaw05200

namespace EdenSeven.Reprice.Bill05200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05200 EdenSeven.Reprice.V0520

theorem checked : Completed 5 flagL flagR payL payR c0520 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill05200
#print axioms EdenSeven.Reprice.Bill05200.checked
