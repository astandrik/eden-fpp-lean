import Q7TriBill07220
import Q7TriFix07220
import Q7TriLaw07220

namespace EdenSeven.Reprice.Bill07220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07220 EdenSeven.Reprice.V0722

theorem checked : Completed 7 flagL flagR payL payR c0722 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill07220
#print axioms EdenSeven.Reprice.Bill07220.checked
