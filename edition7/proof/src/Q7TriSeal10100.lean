import Q7TriBill10100
import Q7TriFix10100
import Q7TriLaw10100

namespace EdenSeven.Reprice.Bill10100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R10100 EdenSeven.Reprice.V1010

theorem checked : Completed 10 flagL flagR payL payR c1010 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill10100
#print axioms EdenSeven.Reprice.Bill10100.checked
