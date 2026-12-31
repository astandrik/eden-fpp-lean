import Q7TriBill10020
import Q7TriFix10020
import Q7TriLaw10020

namespace EdenSeven.Reprice.Bill10020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10020 EdenSeven.Reprice.V1002

theorem checked : Completed 10 flagL flagR payL payR c1002 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill10020
#print axioms EdenSeven.Reprice.Bill10020.checked
