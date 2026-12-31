import Q7TriBill01230
import Q7TriFix01230
import Q7TriLaw01230

namespace EdenSeven.Reprice.Bill01230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01230 EdenSeven.Reprice.V0123

theorem checked : Completed 1 flagL flagR payL payR c0123 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill01230
#print axioms EdenSeven.Reprice.Bill01230.checked
