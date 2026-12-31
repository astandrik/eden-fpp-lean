import Q7TriBill06210
import Q7TriFix06210
import Q7TriLaw06210

namespace EdenSeven.Reprice.Bill06210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06210 EdenSeven.Reprice.V0621

theorem checked : Completed 6 flagL flagR payL payR c0621 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill06210
#print axioms EdenSeven.Reprice.Bill06210.checked
