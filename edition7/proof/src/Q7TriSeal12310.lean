import Q7TriBill12310
import Q7TriFix12310
import Q7TriLaw12310

namespace EdenSeven.Reprice.Bill12310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12310 EdenSeven.Reprice.V1231

theorem checked : Completed 12 flagL flagR payL payR c1231 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill12310
#print axioms EdenSeven.Reprice.Bill12310.checked
