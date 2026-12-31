import Q7TriBill13210
import Q7TriFix13210
import Q7TriLaw13210

namespace EdenSeven.Reprice.Bill13210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13210 EdenSeven.Reprice.V1321

theorem checked : Completed 13 flagL flagR payL payR c1321 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill13210
#print axioms EdenSeven.Reprice.Bill13210.checked
