import Q7TriBill03320
import Q7TriFix03320
import Q7TriLaw03320

namespace EdenSeven.Reprice.Bill03320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03320 EdenSeven.Reprice.V0332

theorem checked : Completed 3 flagL flagR payL payR c0332 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill03320
#print axioms EdenSeven.Reprice.Bill03320.checked
