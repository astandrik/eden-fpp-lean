import Q7TriBill01100
import Q7TriFix01100
import Q7TriLaw01100

namespace EdenSeven.Reprice.Bill01100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01100 EdenSeven.Reprice.V0110

theorem checked : Completed 1 flagL flagR payL payR c0110 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill01100
#print axioms EdenSeven.Reprice.Bill01100.checked
