import Q7TriBill03100
import Q7TriFix03100
import Q7TriLaw03100

namespace EdenSeven.Reprice.Bill03100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R03100 EdenSeven.Reprice.V0310

theorem checked : Completed 3 flagL flagR payL payR c0310 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill03100
#print axioms EdenSeven.Reprice.Bill03100.checked
