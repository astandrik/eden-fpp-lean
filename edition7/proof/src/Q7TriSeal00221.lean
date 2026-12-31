import Q7TriBill00221
import Q7TriFix00221
import Q7TriLaw00221

namespace EdenSeven.Reprice.Bill00221
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00221 EdenSeven.Reprice.V0022

theorem checked : Completed 0 flagL flagR payL payR c0022 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill00221
#print axioms EdenSeven.Reprice.Bill00221.checked
