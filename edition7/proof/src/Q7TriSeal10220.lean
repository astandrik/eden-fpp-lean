import Q7TriBill10220
import Q7TriFix10220
import Q7TriLaw10220

namespace EdenSeven.Reprice.Bill10220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10220 EdenSeven.Reprice.V1022

theorem checked : Completed 10 flagL flagR payL payR c1022 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill10220
#print axioms EdenSeven.Reprice.Bill10220.checked
