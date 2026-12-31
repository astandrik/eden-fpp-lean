import Q7TriBill06100
import Q7TriFix06100
import Q7TriLaw06100

namespace EdenSeven.Reprice.Bill06100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06100 EdenSeven.Reprice.V0610

theorem checked : Completed 6 flagL flagR payL payR c0610 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill06100
#print axioms EdenSeven.Reprice.Bill06100.checked
