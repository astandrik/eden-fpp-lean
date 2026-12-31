import Q7TriBill07130
import Q7TriFix07130
import Q7TriLaw07130

namespace EdenSeven.Reprice.Bill07130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07130 EdenSeven.Reprice.V0713

theorem checked : Completed 7 flagL flagR payL payR c0713 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill07130
#print axioms EdenSeven.Reprice.Bill07130.checked
