import Q7TriBill06220
import Q7TriFix06220
import Q7TriLaw06220

namespace EdenSeven.Reprice.Bill06220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06220 EdenSeven.Reprice.V0622

theorem checked : Completed 6 flagL flagR payL payR c0622 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill06220
#print axioms EdenSeven.Reprice.Bill06220.checked
