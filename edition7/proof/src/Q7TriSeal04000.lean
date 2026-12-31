import Q7TriBill04000
import Q7TriFix04000
import Q7TriLaw04000

namespace EdenSeven.Reprice.Bill04000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04000 EdenSeven.Reprice.V0400

theorem checked : Completed 4 flagL flagR payL payR c0400 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill04000
#print axioms EdenSeven.Reprice.Bill04000.checked
