import Q7TriBill13030
import Q7TriFix13030
import Q7TriLaw13030

namespace EdenSeven.Reprice.Bill13030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13030 EdenSeven.Reprice.V1303

theorem checked : Completed 13 flagL flagR payL payR c1303 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill13030
#print axioms EdenSeven.Reprice.Bill13030.checked
