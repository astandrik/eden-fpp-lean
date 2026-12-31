import Q7TriBill01000
import Q7TriFix01000
import Q7TriLaw01000

namespace EdenSeven.Reprice.Bill01000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01000 EdenSeven.Reprice.V0100

theorem checked : Completed 1 flagL flagR payL payR c0100 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill01000
#print axioms EdenSeven.Reprice.Bill01000.checked
