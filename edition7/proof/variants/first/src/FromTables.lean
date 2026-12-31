import Q7TiltConclusion
import Q7LagFinal

/-! All signed lag inequalities for the actual four-mask law are
    instantiated here. The remaining inputs describe finite tables only. -/
noncomputable section
namespace EdenArticle7
open EdenQuad
set_option autoImplicit false

theorem lower_of_tables (base : GridFee.Checks) (tri : Tri.Tests Tilt.profit Tilt.tilt) :
    (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu :=
  FinalTilt.conclusion base tri Propagate.paid

end EdenArticle7
#check EdenArticle7.lower_of_tables
#print axioms EdenArticle7.lower_of_tables
#print axioms EdenQuad.Propagate.paid
