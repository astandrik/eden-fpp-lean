import Q7TriBill14330
import Q7TriFix14330
import Q7TriLaw14330

namespace EdenSeven.Reprice.Bill14330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14330 EdenSeven.Reprice.V1433

theorem checked : Completed 14 flagL flagR payL payR c1433 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill14330
#print axioms EdenSeven.Reprice.Bill14330.checked
