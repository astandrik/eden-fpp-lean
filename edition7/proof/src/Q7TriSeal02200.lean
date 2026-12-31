import Q7TriBill02200
import Q7TriFix02200
import Q7TriLaw02200

namespace EdenSeven.Reprice.Bill02200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02200 EdenSeven.Reprice.V0220

theorem checked : Completed 2 flagL flagR payL payR c0220 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill02200
#print axioms EdenSeven.Reprice.Bill02200.checked
