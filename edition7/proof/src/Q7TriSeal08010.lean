import Q7TriBill08010
import Q7TriFix08010
import Q7TriLaw08010

namespace EdenSeven.Reprice.Bill08010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08010 EdenSeven.Reprice.V0801

theorem checked : Completed 8 flagL flagR payL payR c0801 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill08010
#print axioms EdenSeven.Reprice.Bill08010.checked
