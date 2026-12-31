import Q7TriBill10130
import Q7TriFix10130
import Q7TriLaw10130

namespace EdenSeven.Reprice.Bill10130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10130 EdenSeven.Reprice.V1013

theorem checked : Completed 10 flagL flagR payL payR c1013 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill10130
#print axioms EdenSeven.Reprice.Bill10130.checked
