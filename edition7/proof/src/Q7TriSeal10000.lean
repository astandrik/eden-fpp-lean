import Q7TriBill10000
import Q7TriFix10000
import Q7TriLaw10000

namespace EdenSeven.Reprice.Bill10000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10000 EdenSeven.Reprice.V1000

theorem checked : Completed 10 flagL flagR payL payR c1000 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill10000
#print axioms EdenSeven.Reprice.Bill10000.checked
