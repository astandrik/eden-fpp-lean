import Q7TriBill09020
import Q7TriFix09020
import Q7TriLaw09020

namespace EdenSeven.Reprice.Bill09020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09020 EdenSeven.Reprice.V0902

theorem checked : Completed 9 flagL flagR payL payR c0902 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill09020
#print axioms EdenSeven.Reprice.Bill09020.checked
