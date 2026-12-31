import Q7TriBill00230
import Q7TriFix00230
import Q7TriLaw00230

namespace EdenSeven.Reprice.Bill00230
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00230 EdenSeven.Reprice.V0023

theorem checked : Completed 0 flagL flagR payL payR c0023 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill00230
#print axioms EdenSeven.Reprice.Bill00230.checked
