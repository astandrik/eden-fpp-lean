import Q7TriBill15010
import Q7TriFix15010
import Q7TriLaw15010

namespace EdenSeven.Reprice.Bill15010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15010 EdenSeven.Reprice.V1501

theorem checked : Completed 15 flagL flagR payL payR c1501 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill15010
#print axioms EdenSeven.Reprice.Bill15010.checked
