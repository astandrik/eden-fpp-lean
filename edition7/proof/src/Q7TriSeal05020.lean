import Q7TriBill05020
import Q7TriFix05020
import Q7TriLaw05020

namespace EdenSeven.Reprice.Bill05020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05020 EdenSeven.Reprice.V0502

theorem checked : Completed 5 flagL flagR payL payR c0502 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill05020
#print axioms EdenSeven.Reprice.Bill05020.checked
