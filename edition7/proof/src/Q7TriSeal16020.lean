import Q7TriBill16020
import Q7TriFix16020
import Q7TriLaw16020

namespace EdenSeven.Reprice.Bill16020
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenSeven.R16020 EdenSeven.Reprice.V1602

theorem checked : Completed 16 flagL flagR payL payR c1602 forest newforest fixes :=
  ⟨⟨linkedforest,safe,paid⟩,repaired⟩

end EdenSeven.Reprice.Bill16020
#print axioms EdenSeven.Reprice.Bill16020.checked
