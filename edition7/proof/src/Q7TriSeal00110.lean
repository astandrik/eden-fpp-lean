import Q7TriBill00110
import Q7TriFix00110
import Q7TriLaw00110

namespace EdenSeven.Reprice.Bill00110
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00110 EdenSeven.Reprice.V0011

theorem checked : Completed 0 flagL flagR payL payR c0011 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill00110
#print axioms EdenSeven.Reprice.Bill00110.checked
