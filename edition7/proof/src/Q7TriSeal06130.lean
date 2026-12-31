import Q7TriBill06130
import Q7TriFix06130
import Q7TriLaw06130

namespace EdenSeven.Reprice.Bill06130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06130 EdenSeven.Reprice.V0613

theorem checked : Completed 6 flagL flagR payL payR c0613 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill06130
#print axioms EdenSeven.Reprice.Bill06130.checked
