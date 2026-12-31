import Q7TriBill11030
import Q7TriFix11030
import Q7TriLaw11030

namespace EdenSeven.Reprice.Bill11030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R11030 EdenSeven.Reprice.V1103

theorem checked : Completed 11 flagL flagR payL payR c1103 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill11030
#print axioms EdenSeven.Reprice.Bill11030.checked
