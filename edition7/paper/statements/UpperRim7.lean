import UpperRoute7
import RimMix7
import RimExposed7
import RimCut7
import X7Signs
import X7SignControls

/-! The modified current proves a slightly larger speed. Recover the
original statement by a strict comparison of the two exact quotients. -/
noncomputable section
namespace EdenArticle7
set_option autoImplicit false
set_option maxRecDepth 50000

theorem upper : EdenAxis.mu ≤ (10^17:ℝ)/244709083731903178 :=
  upper_of_signs EdenUpper1329.all_signs

theorem input_1329 : EdenAxis.mu ≤ (10^17:ℝ)/244709030338783178 :=
  upper.trans (by norm_num)


theorem previous_price : (10:ℝ)^17/244709083731903178 < 10^17/244709069338783178 := by norm_num

theorem passes_threshold : EdenAxis.mu < (4086485:ℝ)/10^7 :=
  upper.trans_lt (by norm_num)

example : Arithmetic1329.numerator + Arithmetic1329.ppNumerator = 244709083731903178 :=
  Arithmetic1329.speed

end EdenArticle7
#check EdenArticle7.passes_threshold
#print axioms EdenArticle7.previous_price
#print axioms EdenArticle7.passes_threshold
#print axioms Arithmetic1329.speed
#print axioms Rim7.exposed
#print axioms Rim7.scalar_mass
#print axioms Rim7.cut_allowed
#check EdenArticle7.upper
#check EdenArticle7.input_1329
#print axioms EdenUpper1329.all_signs
#print axioms EdenArticle7.upper
#print axioms EdenArticle7.input_1329
