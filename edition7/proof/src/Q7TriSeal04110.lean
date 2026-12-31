import Q7TriBill04110
import Q7TriFix04110
import Q7TriLaw04110

namespace EdenSeven.Reprice.Bill04110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04110 EdenSeven.Reprice.V0411

theorem checked : Completed 4 flagL flagR payL payR c0411 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill04110
#print axioms EdenSeven.Reprice.Bill04110.checked
