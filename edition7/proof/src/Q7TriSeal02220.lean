import Q7TriBill02220
import Q7TriFix02220
import Q7TriLaw02220

namespace EdenSeven.Reprice.Bill02220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02220 EdenSeven.Reprice.V0222

theorem checked : Completed 2 flagL flagR payL payR c0222 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill02220
#print axioms EdenSeven.Reprice.Bill02220.checked
