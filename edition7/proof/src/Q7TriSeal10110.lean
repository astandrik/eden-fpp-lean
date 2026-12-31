import Q7TriBill10110
import Q7TriFix10110
import Q7TriLaw10110

namespace EdenSeven.Reprice.Bill10110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10110 EdenSeven.Reprice.V1011

theorem checked : Completed 10 flagL flagR payL payR c1011 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill10110
#print axioms EdenSeven.Reprice.Bill10110.checked
