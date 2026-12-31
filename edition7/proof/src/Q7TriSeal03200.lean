import Q7TriBill03200
import Q7TriFix03200
import Q7TriLaw03200

namespace EdenSeven.Reprice.Bill03200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03200 EdenSeven.Reprice.V0320

theorem checked : Completed 3 flagL flagR payL payR c0320 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill03200
#print axioms EdenSeven.Reprice.Bill03200.checked
