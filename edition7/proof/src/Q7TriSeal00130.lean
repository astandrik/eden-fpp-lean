import Q7TriBill00130
import Q7TriFix00130
import Q7TriLaw00130

namespace EdenSeven.Reprice.Bill00130
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00130 EdenSeven.Reprice.V0013

theorem checked : Completed 0 flagL flagR payL payR c0013 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill00130
#print axioms EdenSeven.Reprice.Bill00130.checked
