import Q7TriBill07030
import Q7TriFix07030
import Q7TriLaw07030

namespace EdenSeven.Reprice.Bill07030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07030 EdenSeven.Reprice.V0703

theorem checked : Completed 7 flagL flagR payL payR c0703 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill07030
#print axioms EdenSeven.Reprice.Bill07030.checked
