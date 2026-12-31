import Q7TriBill05220
import Q7TriFix05220
import Q7TriLaw05220

namespace EdenSeven.Reprice.Bill05220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05220 EdenSeven.Reprice.V0522

theorem checked : Completed 5 flagL flagR payL payR c0522 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill05220
#print axioms EdenSeven.Reprice.Bill05220.checked
