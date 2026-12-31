import Q7TriBill07300
import Q7TriFix07300
import Q7TriLaw07300

namespace EdenSeven.Reprice.Bill07300
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07300 EdenSeven.Reprice.V0730

theorem checked : Completed 7 flagL flagR payL payR c0730 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill07300
#print axioms EdenSeven.Reprice.Bill07300.checked
