import Q7TriBill02310
import Q7TriFix02310
import Q7TriLaw02310

namespace EdenSeven.Reprice.Bill02310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02310 EdenSeven.Reprice.V0231

theorem checked : Completed 2 flagL flagR payL payR c0231 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill02310
#print axioms EdenSeven.Reprice.Bill02310.checked
