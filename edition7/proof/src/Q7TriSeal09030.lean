import Q7TriBill09030
import Q7TriFix09030
import Q7TriLaw09030

namespace EdenSeven.Reprice.Bill09030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09030 EdenSeven.Reprice.V0903

theorem checked : Completed 9 flagL flagR payL payR c0903 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill09030
#print axioms EdenSeven.Reprice.Bill09030.checked
