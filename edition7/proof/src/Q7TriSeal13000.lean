import Q7TriBill13000
import Q7TriFix13000
import Q7TriLaw13000

namespace EdenSeven.Reprice.Bill13000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13000 EdenSeven.Reprice.V1300

theorem checked : Completed 13 flagL flagR payL payR c1300 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill13000
#print axioms EdenSeven.Reprice.Bill13000.checked
