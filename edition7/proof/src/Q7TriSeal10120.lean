import Q7TriBill10120
import Q7TriFix10120
import Q7TriLaw10120

namespace EdenSeven.Reprice.Bill10120
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10120 EdenSeven.Reprice.V1012

theorem checked : Completed 10 flagL flagR payL payR c1012 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill10120
#print axioms EdenSeven.Reprice.Bill10120.checked
