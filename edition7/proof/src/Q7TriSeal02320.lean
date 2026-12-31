import Q7TriBill02320
import Q7TriFix02320
import Q7TriLaw02320

namespace EdenSeven.Reprice.Bill02320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02320 EdenSeven.Reprice.V0232

theorem checked : Completed 2 flagL flagR payL payR c0232 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill02320
#print axioms EdenSeven.Reprice.Bill02320.checked
