import Q7TriBill00220
import Q7TriFix00220
import Q7TriLaw00220

namespace EdenSeven.Reprice.Bill00220
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00220 EdenSeven.Reprice.V0022

theorem checked : Completed 0 flagL flagR payL payR c0022 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill00220
#print axioms EdenSeven.Reprice.Bill00220.checked
