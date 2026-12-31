import Q7TriBill03010
import Q7TriFix03010
import Q7TriLaw03010

namespace EdenSeven.Reprice.Bill03010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03010 EdenSeven.Reprice.V0301

theorem checked : Completed 3 flagL flagR payL payR c0301 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill03010
#print axioms EdenSeven.Reprice.Bill03010.checked
