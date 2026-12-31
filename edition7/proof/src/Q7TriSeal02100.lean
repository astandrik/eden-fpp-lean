import Q7TriBill02100
import Q7TriFix02100
import Q7TriLaw02100

namespace EdenSeven.Reprice.Bill02100
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02100 EdenSeven.Reprice.V0210

theorem checked : Completed 2 flagL flagR payL payR c0210 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill02100
#print axioms EdenSeven.Reprice.Bill02100.checked
