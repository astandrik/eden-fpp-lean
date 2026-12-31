import FromTables
import Q7TriAll
import Q7Lower
import Q7Controls
import Q7TriControls

/-! The new lower bound and a direct formalization of the input endpoint.
Both use a full initial wall in the same rate-one exponential model. -/
noncomputable section
namespace EdenArticle7
set_option autoImplicit false
set_option maxRecDepth 50000

theorem input_21554 : (40169095996119:ℝ)/10^14 ≤ EdenAxis.mu :=
  EdenQuad.Concrete.lower

theorem lower : (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu :=
  lower_of_tables EdenQuad.GridFee.all_checked EdenQuad.Tri.checked

end EdenArticle7
#check EdenArticle7.input_21554
#check EdenArticle7.lower
#print axioms EdenQuad.GridFee.all_checked
#print axioms EdenQuad.Tri.checked
#print axioms EdenArticle7.input_21554
#print axioms EdenArticle7.lower
