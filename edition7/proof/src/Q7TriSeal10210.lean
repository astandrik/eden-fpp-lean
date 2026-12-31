import Q7TriBill10210
import Q7TriFix10210
import Q7TriLaw10210

namespace EdenSeven.Reprice.Bill10210
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10210 EdenSeven.Reprice.V1021

theorem checked : Completed 10 flagL flagR payL payR c1021 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill10210
#print axioms EdenSeven.Reprice.Bill10210.checked
