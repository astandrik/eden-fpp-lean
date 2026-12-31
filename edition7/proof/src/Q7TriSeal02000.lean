import Q7TriBill02000
import Q7TriFix02000
import Q7TriLaw02000

namespace EdenSeven.Reprice.Bill02000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R02000 EdenSeven.Reprice.V0200

theorem checked : Completed 2 flagL flagR payL payR c0200 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill02000
#print axioms EdenSeven.Reprice.Bill02000.checked
