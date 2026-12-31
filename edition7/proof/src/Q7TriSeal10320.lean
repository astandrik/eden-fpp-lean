import Q7TriBill10320
import Q7TriFix10320
import Q7TriLaw10320

namespace EdenSeven.Reprice.Bill10320
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10320 EdenSeven.Reprice.V1032

theorem checked : Completed 10 flagL flagR payL payR c1032 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill10320
#print axioms EdenSeven.Reprice.Bill10320.checked
