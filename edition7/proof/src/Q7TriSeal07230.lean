import Q7TriBill07230
import Q7TriFix07230
import Q7TriLaw07230

namespace EdenSeven.Reprice.Bill07230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07230 EdenSeven.Reprice.V0723

theorem checked : Completed 7 flagL flagR payL payR c0723 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill07230
#print axioms EdenSeven.Reprice.Bill07230.checked
