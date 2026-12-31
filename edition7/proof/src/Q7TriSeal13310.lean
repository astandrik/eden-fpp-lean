import Q7TriBill13310
import Q7TriFix13310
import Q7TriLaw13310

namespace EdenSeven.Reprice.Bill13310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13310 EdenSeven.Reprice.V1331

theorem checked : Completed 13 flagL flagR payL payR c1331 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill13310
#print axioms EdenSeven.Reprice.Bill13310.checked
