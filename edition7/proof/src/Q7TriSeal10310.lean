import Q7TriBill10310
import Q7TriFix10310
import Q7TriLaw10310

namespace EdenSeven.Reprice.Bill10310
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10310 EdenSeven.Reprice.V1031

theorem checked : Completed 10 flagL flagR payL payR c1031 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill10310
#print axioms EdenSeven.Reprice.Bill10310.checked
