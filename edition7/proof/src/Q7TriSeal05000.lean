import Q7TriBill05000
import Q7TriFix05000
import Q7TriLaw05000

namespace EdenSeven.Reprice.Bill05000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05000 EdenSeven.Reprice.V0500

theorem checked : Completed 5 flagL flagR payL payR c0500 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill05000
#print axioms EdenSeven.Reprice.Bill05000.checked
