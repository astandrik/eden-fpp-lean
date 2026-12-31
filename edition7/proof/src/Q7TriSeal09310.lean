import Q7TriBill09310
import Q7TriFix09310
import Q7TriLaw09310

namespace EdenSeven.Reprice.Bill09310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09310 EdenSeven.Reprice.V0931

theorem checked : Completed 9 flagL flagR payL payR c0931 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill09310
#print axioms EdenSeven.Reprice.Bill09310.checked
