import Q7TriBill02300
import Q7TriFix02300
import Q7TriLaw02300

namespace EdenSeven.Reprice.Bill02300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02300 EdenSeven.Reprice.V0230

theorem checked : Completed 2 flagL flagR payL payR c0230 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill02300
#print axioms EdenSeven.Reprice.Bill02300.checked
