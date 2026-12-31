import Q7TriBill03020
import Q7TriFix03020
import Q7TriLaw03020

namespace EdenSeven.Reprice.Bill03020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03020 EdenSeven.Reprice.V0302

theorem checked : Completed 3 flagL flagR payL payR c0302 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill03020
#print axioms EdenSeven.Reprice.Bill03020.checked
