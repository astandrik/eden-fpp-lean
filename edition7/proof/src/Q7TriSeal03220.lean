import Q7TriBill03220
import Q7TriFix03220
import Q7TriLaw03220

namespace EdenSeven.Reprice.Bill03220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03220 EdenSeven.Reprice.V0322

theorem checked : Completed 3 flagL flagR payL payR c0322 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill03220
#print axioms EdenSeven.Reprice.Bill03220.checked
