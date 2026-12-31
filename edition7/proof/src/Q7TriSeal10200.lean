import Q7TriBill10200
import Q7TriFix10200
import Q7TriLaw10200

namespace EdenSeven.Reprice.Bill10200
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10200 EdenSeven.Reprice.V1020

theorem checked : Completed 10 flagL flagR payL payR c1020 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill10200
#print axioms EdenSeven.Reprice.Bill10200.checked
