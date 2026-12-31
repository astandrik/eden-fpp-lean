import Q7TriBill12010
import Q7TriFix12010
import Q7TriLaw12010

namespace EdenSeven.Reprice.Bill12010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R12010 EdenSeven.Reprice.V1201

theorem checked : Completed 12 flagL flagR payL payR c1201 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill12010
#print axioms EdenSeven.Reprice.Bill12010.checked
