import FromTables
import Q7TriAll
import Q7Controls
import Q7TriControls

/-! Use the stronger comparison directly. The earlier numerical endpoint
is a corollary here. Its original direct certificate remains in the baseline. -/
noncomputable section
namespace EdenArticle7
set_option autoImplicit false
set_option maxRecDepth 50000

theorem lower : (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu :=
  lower_of_tables EdenQuad.Tri.sizes EdenQuad.Tri.checked

theorem input_21554 : (40169095996119:ℝ)/10^14 ≤ EdenAxis.mu :=
  le_trans (by norm_num) lower

end EdenArticle7
#check EdenArticle7.input_21554
#check EdenArticle7.lower
#print axioms EdenQuad.Tri.sizes
#print axioms EdenQuad.Tri.checked
#print axioms EdenArticle7.input_21554
#print axioms EdenArticle7.lower
