import Q7TriBill01110
import Q7TriFix01110
import Q7TriLaw01110

namespace EdenSeven.Reprice.Bill01110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01110 EdenSeven.Reprice.V0111

theorem checked : Completed 1 flagL flagR payL payR c0111 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill01110
#print axioms EdenSeven.Reprice.Bill01110.checked
