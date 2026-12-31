import Q7TriBill02110
import Q7TriFix02110
import Q7TriLaw02110

namespace EdenSeven.Reprice.Bill02110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02110 EdenSeven.Reprice.V0211

theorem checked : Completed 2 flagL flagR payL payR c0211 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill02110
#print axioms EdenSeven.Reprice.Bill02110.checked
