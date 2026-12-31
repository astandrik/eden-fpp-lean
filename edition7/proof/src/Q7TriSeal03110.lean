import Q7TriBill03110
import Q7TriFix03110
import Q7TriLaw03110

namespace EdenSeven.Reprice.Bill03110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03110 EdenSeven.Reprice.V0311

theorem checked : Completed 3 flagL flagR payL payR c0311 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill03110
#print axioms EdenSeven.Reprice.Bill03110.checked
