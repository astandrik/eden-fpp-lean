import Q7TriBill03030
import Q7TriFix03030
import Q7TriLaw03030

namespace EdenSeven.Reprice.Bill03030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03030 EdenSeven.Reprice.V0303

theorem checked : Completed 3 flagL flagR payL payR c0303 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill03030
#print axioms EdenSeven.Reprice.Bill03030.checked
