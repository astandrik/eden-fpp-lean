import Q7TriBill13200
import Q7TriFix13200
import Q7TriLaw13200

namespace EdenSeven.Reprice.Bill13200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13200 EdenSeven.Reprice.V1320

theorem checked : Completed 13 flagL flagR payL payR c1320 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill13200
#print axioms EdenSeven.Reprice.Bill13200.checked
