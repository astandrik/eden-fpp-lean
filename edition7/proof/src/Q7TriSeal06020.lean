import Q7TriBill06020
import Q7TriFix06020
import Q7TriLaw06020

namespace EdenSeven.Reprice.Bill06020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R06020 EdenSeven.Reprice.V0602

theorem checked : Completed 6 flagL flagR payL payR c0602 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill06020
#print axioms EdenSeven.Reprice.Bill06020.checked
