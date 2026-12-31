import Q7TriBill01310
import Q7TriFix01310
import Q7TriLaw01310

namespace EdenSeven.Reprice.Bill01310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01310 EdenSeven.Reprice.V0131

theorem checked : Completed 1 flagL flagR payL payR c0131 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill01310
#print axioms EdenSeven.Reprice.Bill01310.checked
