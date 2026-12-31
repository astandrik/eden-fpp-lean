import Q7TriBill05120
import Q7TriFix05120
import Q7TriLaw05120

namespace EdenSeven.Reprice.Bill05120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05120 EdenSeven.Reprice.V0512

theorem checked : Completed 5 flagL flagR payL payR c0512 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill05120
#print axioms EdenSeven.Reprice.Bill05120.checked
