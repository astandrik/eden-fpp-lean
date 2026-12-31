import Q7TriBill07210
import Q7TriFix07210
import Q7TriLaw07210

namespace EdenSeven.Reprice.Bill07210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07210 EdenSeven.Reprice.V0721

theorem checked : Completed 7 flagL flagR payL payR c0721 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill07210
#print axioms EdenSeven.Reprice.Bill07210.checked
