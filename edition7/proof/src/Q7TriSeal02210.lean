import Q7TriBill02210
import Q7TriFix02210
import Q7TriLaw02210

namespace EdenSeven.Reprice.Bill02210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02210 EdenSeven.Reprice.V0221

theorem checked : Completed 2 flagL flagR payL payR c0221 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill02210
#print axioms EdenSeven.Reprice.Bill02210.checked
