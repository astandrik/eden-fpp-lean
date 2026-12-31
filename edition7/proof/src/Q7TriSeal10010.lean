import Q7TriBill10010
import Q7TriFix10010
import Q7TriLaw10010

namespace EdenSeven.Reprice.Bill10010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10010 EdenSeven.Reprice.V1001

theorem checked : Completed 10 flagL flagR payL payR c1001 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill10010
#print axioms EdenSeven.Reprice.Bill10010.checked
