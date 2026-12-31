import Q7TriBill05310
import Q7TriFix05310
import Q7TriLaw05310

namespace EdenSeven.Reprice.Bill05310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R05310 EdenSeven.Reprice.V0531

theorem checked : Completed 5 flagL flagR payL payR c0531 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill05310
#print axioms EdenSeven.Reprice.Bill05310.checked
