import Q7TriBill14010
import Q7TriFix14010
import Q7TriLaw14010

namespace EdenSeven.Reprice.Bill14010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R14010 EdenSeven.Reprice.V1401

theorem checked : Completed 14 flagL flagR payL payR c1401 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill14010
#print axioms EdenSeven.Reprice.Bill14010.checked
