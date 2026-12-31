import UpperRoute7
import X7Signs
import X7SignControls

/-! The modified current proves a slightly larger speed. Recover the
original statement by a strict comparison of the two exact quotients. -/
noncomputable section
namespace EdenArticle7
set_option autoImplicit false
set_option maxRecDepth 50000

theorem upper : EdenAxis.mu ≤ (10^17:ℝ)/244709069338783178 :=
  upper_of_signs EdenUpper1329.all_signs

theorem input_1329 : EdenAxis.mu ≤ (10^17:ℝ)/244709030338783178 :=
  upper.trans (by norm_num)

end EdenArticle7
#check EdenArticle7.upper
#check EdenArticle7.input_1329
#print axioms EdenUpper1329.all_signs
#print axioms EdenArticle7.upper
#print axioms EdenArticle7.input_1329
