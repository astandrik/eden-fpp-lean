import Q7TriBill03130
import Q7TriFix03130
import Q7TriLaw03130

namespace EdenSeven.Reprice.Bill03130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03130 EdenSeven.Reprice.V0313

theorem checked : Completed 3 flagL flagR payL payR c0313 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill03130
#print axioms EdenSeven.Reprice.Bill03130.checked
