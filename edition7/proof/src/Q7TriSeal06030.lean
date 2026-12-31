import Q7TriBill06030
import Q7TriFix06030
import Q7TriLaw06030

namespace EdenSeven.Reprice.Bill06030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06030 EdenSeven.Reprice.V0603

theorem checked : Completed 6 flagL flagR payL payR c0603 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill06030
#print axioms EdenSeven.Reprice.Bill06030.checked
