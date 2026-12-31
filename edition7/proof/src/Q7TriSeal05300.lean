import Q7TriBill05300
import Q7TriFix05300
import Q7TriLaw05300

namespace EdenSeven.Reprice.Bill05300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05300 EdenSeven.Reprice.V0530

theorem checked : Completed 5 flagL flagR payL payR c0530 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill05300
#print axioms EdenSeven.Reprice.Bill05300.checked
