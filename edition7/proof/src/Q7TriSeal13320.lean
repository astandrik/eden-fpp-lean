import Q7TriBill13320
import Q7TriFix13320
import Q7TriLaw13320

namespace EdenSeven.Reprice.Bill13320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13320 EdenSeven.Reprice.V1332

theorem checked : Completed 13 flagL flagR payL payR c1332 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill13320
#print axioms EdenSeven.Reprice.Bill13320.checked
