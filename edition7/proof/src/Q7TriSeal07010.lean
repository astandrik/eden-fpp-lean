import Q7TriBill07010
import Q7TriFix07010
import Q7TriLaw07010

namespace EdenSeven.Reprice.Bill07010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07010 EdenSeven.Reprice.V0701

theorem checked : Completed 7 flagL flagR payL payR c0701 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill07010
#print axioms EdenSeven.Reprice.Bill07010.checked
