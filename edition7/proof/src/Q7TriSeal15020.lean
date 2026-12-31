import Q7TriBill15020
import Q7TriFix15020
import Q7TriLaw15020

namespace EdenSeven.Reprice.Bill15020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R15020 EdenSeven.Reprice.V1502

theorem checked : Completed 15 flagL flagR payL payR c1502 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill15020
#print axioms EdenSeven.Reprice.Bill15020.checked
