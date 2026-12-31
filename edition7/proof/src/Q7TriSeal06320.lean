import Q7TriBill06320
import Q7TriFix06320
import Q7TriLaw06320

namespace EdenSeven.Reprice.Bill06320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06320 EdenSeven.Reprice.V0632

theorem checked : Completed 6 flagL flagR payL payR c0632 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill06320
#print axioms EdenSeven.Reprice.Bill06320.checked
