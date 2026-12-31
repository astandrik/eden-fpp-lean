import U7Engine
import X7Route
import U7Sign
import U7Controls

/-! The sign predicate on the actual finite data has the same arguments
and order as the planar comparison. -/
noncomputable section
namespace EdenArticle7
set_option autoImplicit false

theorem route_agrees : Signed1329.Route.ContactSigns = Signed1329.BaseSigns := rfl

theorem upper_of_signs (ok : Signed1329.Route.ContactSigns) :
    EdenAxis.mu ≤ (10^17:ℝ)/244709083731903178 :=
  Marked1329.WestGate.axis ok

end EdenArticle7
#check EdenArticle7.upper_of_signs
#print axioms EdenArticle7.route_agrees
#print axioms EdenArticle7.upper_of_signs
