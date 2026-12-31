import Q7TriBill13110
import Q7TriFix13110
import Q7TriLaw13110

namespace EdenSeven.Reprice.Bill13110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13110 EdenSeven.Reprice.V1311

theorem checked : Completed 13 flagL flagR payL payR c1311 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill13110
#print axioms EdenSeven.Reprice.Bill13110.checked
