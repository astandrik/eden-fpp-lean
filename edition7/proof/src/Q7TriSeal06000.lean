import Q7TriBill06000
import Q7TriFix06000
import Q7TriLaw06000

namespace EdenSeven.Reprice.Bill06000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06000 EdenSeven.Reprice.V0600

theorem checked : Completed 6 flagL flagR payL payR c0600 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill06000
#print axioms EdenSeven.Reprice.Bill06000.checked
