import Q7TriBill09010
import Q7TriFix09010
import Q7TriLaw09010

namespace EdenSeven.Reprice.Bill09010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09010 EdenSeven.Reprice.V0901

theorem checked : Completed 9 flagL flagR payL payR c0901 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill09010
#print axioms EdenSeven.Reprice.Bill09010.checked
