import Q7TriBill10230
import Q7TriFix10230
import Q7TriLaw10230

namespace EdenSeven.Reprice.Bill10230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10230 EdenSeven.Reprice.V1023

theorem checked : Completed 10 flagL flagR payL payR c1023 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill10230
#print axioms EdenSeven.Reprice.Bill10230.checked
