import Q7TriBill06230
import Q7TriFix06230
import Q7TriLaw06230

namespace EdenSeven.Reprice.Bill06230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06230 EdenSeven.Reprice.V0623

theorem checked : Completed 6 flagL flagR payL payR c0623 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill06230
#print axioms EdenSeven.Reprice.Bill06230.checked
