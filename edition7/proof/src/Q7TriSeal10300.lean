import Q7TriBill10300
import Q7TriFix10300
import Q7TriLaw10300

namespace EdenSeven.Reprice.Bill10300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10300 EdenSeven.Reprice.V1030

theorem checked : Completed 10 flagL flagR payL payR c1030 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill10300
#print axioms EdenSeven.Reprice.Bill10300.checked
