import Q7TriBill08300
import Q7TriFix08300
import Q7TriLaw08300

namespace EdenSeven.Reprice.Bill08300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08300 EdenSeven.Reprice.V0830

theorem checked : Completed 8 flagL flagR payL payR c0830 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill08300
#print axioms EdenSeven.Reprice.Bill08300.checked
