import Q7TriBill07000
import Q7TriFix07000
import Q7TriLaw07000

namespace EdenSeven.Reprice.Bill07000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07000 EdenSeven.Reprice.V0700

theorem checked : Completed 7 flagL flagR payL payR c0700 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill07000
#print axioms EdenSeven.Reprice.Bill07000.checked
