import Q7TriBill12220
import Q7TriFix12220
import Q7TriLaw12220

namespace EdenSeven.Reprice.Bill12220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12220 EdenSeven.Reprice.V1222

theorem checked : Completed 12 flagL flagR payL payR c1222 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill12220
#print axioms EdenSeven.Reprice.Bill12220.checked
