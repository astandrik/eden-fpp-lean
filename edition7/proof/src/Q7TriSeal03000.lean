import Q7TriBill03000
import Q7TriFix03000
import Q7TriLaw03000

namespace EdenSeven.Reprice.Bill03000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03000 EdenSeven.Reprice.V0300

theorem checked : Completed 3 flagL flagR payL payR c0300 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill03000
#print axioms EdenSeven.Reprice.Bill03000.checked
