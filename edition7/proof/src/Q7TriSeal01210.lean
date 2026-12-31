import Q7TriBill01210
import Q7TriFix01210
import Q7TriLaw01210

namespace EdenSeven.Reprice.Bill01210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01210 EdenSeven.Reprice.V0121

theorem checked : Completed 1 flagL flagR payL payR c0121 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill01210
#print axioms EdenSeven.Reprice.Bill01210.checked
