import Q7TriBill03330
import Q7TriFix03330
import Q7TriLaw03330

namespace EdenSeven.Reprice.Bill03330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03330 EdenSeven.Reprice.V0333

theorem checked : Completed 3 flagL flagR payL payR c0333 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill03330
#print axioms EdenSeven.Reprice.Bill03330.checked
