import Q7TriBill13010
import Q7TriFix13010
import Q7TriLaw13010

namespace EdenSeven.Reprice.Bill13010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R13010 EdenSeven.Reprice.V1301

theorem checked : Completed 13 flagL flagR payL payR c1301 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill13010
#print axioms EdenSeven.Reprice.Bill13010.checked
