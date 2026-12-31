import Q7TriBill13120
import Q7TriFix13120
import Q7TriLaw13120

namespace EdenSeven.Reprice.Bill13120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13120 EdenSeven.Reprice.V1312

theorem checked : Completed 13 flagL flagR payL payR c1312 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill13120
#print axioms EdenSeven.Reprice.Bill13120.checked
