import Q7TriBill05210
import Q7TriFix05210
import Q7TriLaw05210

namespace EdenSeven.Reprice.Bill05210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05210 EdenSeven.Reprice.V0521

theorem checked : Completed 5 flagL flagR payL payR c0521 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill05210
#print axioms EdenSeven.Reprice.Bill05210.checked
