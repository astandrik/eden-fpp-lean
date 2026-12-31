import Q7TriBill15220
import Q7TriFix15220
import Q7TriLaw15220

namespace EdenSeven.Reprice.Bill15220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15220 EdenSeven.Reprice.V1522

theorem checked : Completed 15 flagL flagR payL payR c1522 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill15220
#print axioms EdenSeven.Reprice.Bill15220.checked
