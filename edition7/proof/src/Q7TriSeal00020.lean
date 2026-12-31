import Q7TriBill00020
import Q7TriFix00020
import Q7TriLaw00020

namespace EdenSeven.Reprice.Bill00020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00020 EdenSeven.Reprice.V0002

theorem checked : Completed 0 flagL flagR payL payR c0002 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill00020
#print axioms EdenSeven.Reprice.Bill00020.checked
