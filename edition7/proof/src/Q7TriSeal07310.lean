import Q7TriBill07310
import Q7TriFix07310
import Q7TriLaw07310

namespace EdenSeven.Reprice.Bill07310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07310 EdenSeven.Reprice.V0731

theorem checked : Completed 7 flagL flagR payL payR c0731 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill07310
#print axioms EdenSeven.Reprice.Bill07310.checked
