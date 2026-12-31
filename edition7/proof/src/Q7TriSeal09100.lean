import Q7TriBill09100
import Q7TriFix09100
import Q7TriLaw09100

namespace EdenSeven.Reprice.Bill09100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R09100 EdenSeven.Reprice.V0910

theorem checked : Completed 9 flagL flagR payL payR c0910 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill09100
#print axioms EdenSeven.Reprice.Bill09100.checked
