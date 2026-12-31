import Q7TriBill05100
import Q7TriFix05100
import Q7TriLaw05100

namespace EdenSeven.Reprice.Bill05100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05100 EdenSeven.Reprice.V0510

theorem checked : Completed 5 flagL flagR payL payR c0510 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill05100
#print axioms EdenSeven.Reprice.Bill05100.checked
