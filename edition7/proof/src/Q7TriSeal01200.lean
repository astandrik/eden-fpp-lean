import Q7TriBill01200
import Q7TriFix01200
import Q7TriLaw01200

namespace EdenSeven.Reprice.Bill01200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01200 EdenSeven.Reprice.V0120

theorem checked : Completed 1 flagL flagR payL payR c0120 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill01200
#print axioms EdenSeven.Reprice.Bill01200.checked
