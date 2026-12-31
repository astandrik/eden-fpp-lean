import Q7TriBill13100
import Q7TriFix13100
import Q7TriLaw13100

namespace EdenSeven.Reprice.Bill13100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13100 EdenSeven.Reprice.V1310

theorem checked : Completed 13 flagL flagR payL payR c1310 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill13100
#print axioms EdenSeven.Reprice.Bill13100.checked
