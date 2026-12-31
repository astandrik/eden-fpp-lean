import Q7TriBill06010
import Q7TriFix06010
import Q7TriLaw06010

namespace EdenSeven.Reprice.Bill06010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06010 EdenSeven.Reprice.V0601

theorem checked : Completed 6 flagL flagR payL payR c0601 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill06010
#print axioms EdenSeven.Reprice.Bill06010.checked
