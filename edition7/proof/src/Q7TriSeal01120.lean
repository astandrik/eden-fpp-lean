import Q7TriBill01120
import Q7TriFix01120
import Q7TriLaw01120

namespace EdenSeven.Reprice.Bill01120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01120 EdenSeven.Reprice.V0112

theorem checked : Completed 1 flagL flagR payL payR c0112 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill01120
#print axioms EdenSeven.Reprice.Bill01120.checked
