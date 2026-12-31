import Q7TriBill02030
import Q7TriFix02030
import Q7TriLaw02030

namespace EdenSeven.Reprice.Bill02030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02030 EdenSeven.Reprice.V0203

theorem checked : Completed 2 flagL flagR payL payR c0203 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill02030
#print axioms EdenSeven.Reprice.Bill02030.checked
