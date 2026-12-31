import Q7TriBill12320
import Q7TriFix12320
import Q7TriLaw12320

namespace EdenSeven.Reprice.Bill12320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12320 EdenSeven.Reprice.V1232

theorem checked : Completed 12 flagL flagR payL payR c1232 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill12320
#print axioms EdenSeven.Reprice.Bill12320.checked
