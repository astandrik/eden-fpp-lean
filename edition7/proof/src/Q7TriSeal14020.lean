import Q7TriBill14020
import Q7TriFix14020
import Q7TriLaw14020

namespace EdenSeven.Reprice.Bill14020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14020 EdenSeven.Reprice.V1402

theorem checked : Completed 14 flagL flagR payL payR c1402 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill14020
#print axioms EdenSeven.Reprice.Bill14020.checked
