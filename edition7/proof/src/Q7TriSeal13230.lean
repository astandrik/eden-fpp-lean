import Q7TriBill13230
import Q7TriFix13230
import Q7TriLaw13230

namespace EdenSeven.Reprice.Bill13230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13230 EdenSeven.Reprice.V1323

theorem checked : Completed 13 flagL flagR payL payR c1323 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill13230
#print axioms EdenSeven.Reprice.Bill13230.checked
