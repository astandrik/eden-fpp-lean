import Q7TriBill01300
import Q7TriFix01300
import Q7TriLaw01300

namespace EdenSeven.Reprice.Bill01300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01300 EdenSeven.Reprice.V0130

theorem checked : Completed 1 flagL flagR payL payR c0130 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill01300
#print axioms EdenSeven.Reprice.Bill01300.checked
