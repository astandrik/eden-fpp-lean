import Q7TriBill12300
import Q7TriFix12300
import Q7TriLaw12300

namespace EdenSeven.Reprice.Bill12300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12300 EdenSeven.Reprice.V1230

theorem checked : Completed 12 flagL flagR payL payR c1230 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill12300
#print axioms EdenSeven.Reprice.Bill12300.checked
