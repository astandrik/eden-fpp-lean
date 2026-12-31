import Q7TriBill00330
import Q7TriFix00330
import Q7TriLaw00330

namespace EdenSeven.Reprice.Bill00330
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00330 EdenSeven.Reprice.V0033

theorem checked : Completed 0 flagL flagR payL payR c0033 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill00330
#print axioms EdenSeven.Reprice.Bill00330.checked
