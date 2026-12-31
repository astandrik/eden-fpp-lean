import Q7TriBill07320
import Q7TriFix07320
import Q7TriLaw07320

namespace EdenSeven.Reprice.Bill07320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07320 EdenSeven.Reprice.V0732

theorem checked : Completed 7 flagL flagR payL payR c0732 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill07320
#print axioms EdenSeven.Reprice.Bill07320.checked
