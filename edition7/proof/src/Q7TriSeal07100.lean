import Q7TriBill07100
import Q7TriFix07100
import Q7TriLaw07100

namespace EdenSeven.Reprice.Bill07100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07100 EdenSeven.Reprice.V0710

theorem checked : Completed 7 flagL flagR payL payR c0710 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill07100
#print axioms EdenSeven.Reprice.Bill07100.checked
