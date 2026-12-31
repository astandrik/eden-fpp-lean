import Q7TriBill00000
import Q7TriFix00000
import Q7TriLaw00000

namespace EdenSeven.Reprice.Bill00000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00000 EdenSeven.Reprice.V0000

theorem checked : Completed 0 flagL flagR payL payR c0000 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill00000
#print axioms EdenSeven.Reprice.Bill00000.checked
