import Q7TriBill04210
import Q7TriFix04210
import Q7TriLaw04210

namespace EdenSeven.Reprice.Bill04210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04210 EdenSeven.Reprice.V0421

theorem checked : Completed 4 flagL flagR payL payR c0421 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill04210
#print axioms EdenSeven.Reprice.Bill04210.checked
