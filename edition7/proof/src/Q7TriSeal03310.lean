import Q7TriBill03310
import Q7TriFix03310
import Q7TriLaw03310

namespace EdenSeven.Reprice.Bill03310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03310 EdenSeven.Reprice.V0331

theorem checked : Completed 3 flagL flagR payL payR c0331 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill03310
#print axioms EdenSeven.Reprice.Bill03310.checked
