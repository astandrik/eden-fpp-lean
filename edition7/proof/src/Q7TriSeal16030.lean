import Q7TriBill16030
import Q7TriFix16030
import Q7TriLaw16030

namespace EdenSeven.Reprice.Bill16030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R16030 EdenSeven.Reprice.V1603

theorem checked : Completed 16 flagL flagR payL payR c1603 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill16030
#print axioms EdenSeven.Reprice.Bill16030.checked
