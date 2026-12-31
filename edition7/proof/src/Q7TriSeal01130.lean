import Q7TriBill01130
import Q7TriFix01130
import Q7TriLaw01130

namespace EdenSeven.Reprice.Bill01130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01130 EdenSeven.Reprice.V0113

theorem checked : Completed 1 flagL flagR payL payR c0113 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill01130
#print axioms EdenSeven.Reprice.Bill01130.checked
