import Q7TriBill13020
import Q7TriFix13020
import Q7TriLaw13020

namespace EdenSeven.Reprice.Bill13020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13020 EdenSeven.Reprice.V1302

theorem checked : Completed 13 flagL flagR payL payR c1302 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill13020
#print axioms EdenSeven.Reprice.Bill13020.checked
