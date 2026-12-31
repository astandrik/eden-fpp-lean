import Q7TriBill15210
import Q7TriFix15210
import Q7TriLaw15210

namespace EdenSeven.Reprice.Bill15210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15210 EdenSeven.Reprice.V1521

theorem checked : Completed 15 flagL flagR payL payR c1521 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill15210
#print axioms EdenSeven.Reprice.Bill15210.checked
