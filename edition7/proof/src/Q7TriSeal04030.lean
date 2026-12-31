import Q7TriBill04030
import Q7TriFix04030
import Q7TriLaw04030

namespace EdenSeven.Reprice.Bill04030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R04030 EdenSeven.Reprice.V0403

theorem checked : Completed 4 flagL flagR payL payR c0403 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill04030
#print axioms EdenSeven.Reprice.Bill04030.checked
