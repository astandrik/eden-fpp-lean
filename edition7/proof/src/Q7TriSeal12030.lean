import Q7TriBill12030
import Q7TriFix12030
import Q7TriLaw12030

namespace EdenSeven.Reprice.Bill12030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12030 EdenSeven.Reprice.V1203

theorem checked : Completed 12 flagL flagR payL payR c1203 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill12030
#print axioms EdenSeven.Reprice.Bill12030.checked
