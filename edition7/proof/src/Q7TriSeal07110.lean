import Q7TriBill07110
import Q7TriFix07110
import Q7TriLaw07110

namespace EdenSeven.Reprice.Bill07110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R07110 EdenSeven.Reprice.V0711

theorem checked : Completed 7 flagL flagR payL payR c0711 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill07110
#print axioms EdenSeven.Reprice.Bill07110.checked
