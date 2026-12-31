import Q7TriBill01010
import Q7TriFix01010
import Q7TriLaw01010

namespace EdenSeven.Reprice.Bill01010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R01010 EdenSeven.Reprice.V0101

theorem checked : Completed 1 flagL flagR payL payR c0101 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill01010
#print axioms EdenSeven.Reprice.Bill01010.checked
