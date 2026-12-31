import Q7TriBill00030
import Q7TriFix00030
import Q7TriLaw00030

namespace EdenSeven.Reprice.Bill00030
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R00030 EdenSeven.Reprice.V0003

theorem checked : Completed 0 flagL flagR payL payR c0003 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill00030
#print axioms EdenSeven.Reprice.Bill00030.checked
