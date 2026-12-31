import Q7TriBill08320
import Q7TriFix08320
import Q7TriLaw08320

namespace EdenSeven.Reprice.Bill08320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R08320 EdenSeven.Reprice.V0832

theorem checked : Completed 8 flagL flagR payL payR c0832 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill08320
#print axioms EdenSeven.Reprice.Bill08320.checked
